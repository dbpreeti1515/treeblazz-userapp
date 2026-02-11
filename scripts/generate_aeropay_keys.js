const https = require('https');

// Configuration from AeropayConstants (verified from file)
const CONFIG = {
    baseUrl: 'https://api.sandbox-pay.aero.inc',
    apiKey: '8e7291d8-d637-40c6-85fa-14883892e884',
    apiSecret: 'dc4d22e3-9f8a-43c6-b8a9-c515aea28850',
    merchantId: '1584' // TreeBlazz Merchant ID
};

// Helper function for API requests
function makeRequest(endpoint, method, body, token = null) {
    return new Promise((resolve, reject) => {
        const url = new URL(CONFIG.baseUrl + endpoint);
        const options = {
            method: method,
            headers: {
                'Content-Type': 'application/json',
                'accept': 'application/json'
            }
        };

        if (token) {
            options.headers['authorizationToken'] = `Bearer ${token}`;
        }

        const req = https.request(url, options, (res) => {
            let data = '';
            res.on('data', (chunk) => data += chunk);
            res.on('end', () => {
                try {
                    const parsed = JSON.parse(data);
                    if (res.statusCode >= 200 && res.statusCode < 300) {
                        resolve(parsed);
                    } else {
                        reject({ statusCode: res.statusCode, body: parsed });
                    }
                } catch (e) {
                    reject({ statusCode: res.statusCode, body: data, error: e });
                }
            });
        });

        req.on('error', (e) => reject(e));

        if (body) {
            req.write(JSON.stringify(body));
        }
        req.end();
    });
}

async function generateKeys() {
    try {
        console.log('🔄 1. Generating Merchant Token...');
        const tokenResponse = await makeRequest('/token', 'POST', {
            api_key: CONFIG.apiKey,
            api_secret: CONFIG.apiSecret,
            scope: 'merchant',
            id: CONFIG.merchantId
        });

        const merchantToken = tokenResponse.token;
        console.log('✅ Merchant Token Generated');

        console.log('\n🔄 2. Generating Webhook Signing Key...');
        const signingKeyResponse = await makeRequest('/createWebhookSigningKey', 'POST', {}, merchantToken);

        console.log('\n==========================================');
        console.log('🎉 SUCCESS! Here are your Aeropay credentials:');
        console.log('==========================================');
        console.log(`Merchant Token: ${merchantToken.substring(0, 20)}...`);
        console.log(`Signing Key:    ${signingKeyResponse.signingKey}`);
        console.log('==========================================');

        console.log('\nNEXT STEPS:');
        console.log('Run this command to configure Firebase:');
        console.log(`firebase functions:config:set aeropay.signing_key="${signingKeyResponse.signingKey}"`);

    } catch (error) {
        console.error('❌ Error:', JSON.stringify(error, null, 2));
    }
}

generateKeys();
