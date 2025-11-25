import 'package:flutter/cupertino.dart';

extension ToSliver on Widget {
  SliverToBoxAdapter toSliver() {
    return SliverToBoxAdapter(child: this);
  }
}
