import 'package:custom_library/presentation/home/widgets/refresher.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = IndicatorController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Home'),
      ),
      body: SafeArea(
        child: IceCreamIndicator(
          controller: _controller,
          child: ExampleList(
            physics: AlwaysScrollableScrollPhysics(
              parent: ClampingWithOverscrollPhysics(state: _controller),
            ),
          ),
          // child: ListView.builder(
          //   physics: AlwaysScrollableScrollPhysics(
          //       parent: ClampingWithOverscrollPhysics(
          //     state: _controller,
          //   )),
          //   itemBuilder: (context, index) {
          //     return ListTile(
          //       title: Text('Item $index'),
          //     );
          //   },
          //   itemCount: 10,
          // ),
        ),
      ),
    );
  }
}

class ExampleList extends StatelessWidget {
  final int itemCount;
  final bool countElements;
  final bool reverse;
  final Color? backgroundColor;
  final ScrollPhysics physics;
  final Widget? leading;

  const ExampleList({
    super.key,
    this.reverse = false,
    this.countElements = false,
    this.backgroundColor,
    this.itemCount = 10,
    this.physics = const AlwaysScrollableScrollPhysics(
      parent: ClampingScrollPhysics(),
    ),
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: const [
          BoxShadow(
            blurRadius: 2,
            // color: Colors.black12,
            color: Colors.white,
            spreadRadius: 0.5,
            offset: Offset(0.0, .0),
          )
        ],
      ),
      child: CustomScrollView(
        physics: physics,
        reverse: reverse,
        slivers: [
          if (leading != null && !reverse) SliverToBoxAdapter(child: leading!),
          SliverList.separated(
            itemBuilder: (BuildContext context, int index) => countElements
                ? Element(
                    child: Center(
                      child: Text(
                        "${index + 1}",
                        style: const TextStyle(),
                      ),
                    ),
                  )
                : const Element(),
            itemCount: itemCount,
            separatorBuilder: (BuildContext context, int index) => Divider(
              height: 0,
              color: theme.colorScheme.surfaceContainer,
              thickness: 1,
            ),
          ),
          if (leading != null && reverse) SliverToBoxAdapter(child: leading!),
        ],
      ),
    );
  }
}

class Element extends StatelessWidget {
  final Widget? child;

  const Element({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          AppCard(height: 80, width: 80, child: child),
          const SizedBox(width: 20),
          const Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppCard(height: 8, width: double.infinity),
                AppCard(height: 8, width: double.infinity),
                AppCard(height: 8, width: 200),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class AppCard extends StatelessWidget {
  final Widget? child;
  final double? width;
  final double? height;
  final EdgeInsets? margin;

  const AppCard({
    super.key,
    this.width,
    this.height,
    this.child,
    this.margin = const EdgeInsets.only(bottom: 10),
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: margin,
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        border: Border.all(
          color: theme.colorScheme.surfaceContainerHighest,
        ),
        borderRadius: const BorderRadius.all(
          Radius.circular(10),
        ),
      ),
      child: child,
    );
  }
}
