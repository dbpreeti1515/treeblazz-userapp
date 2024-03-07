import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:tree_blazz_01/provider/notifiers/cart_notifier.dart';

List<SingleChildWidget> provider = [
  ChangeNotifierProvider(create: (context) => CartNotifier()),
];
