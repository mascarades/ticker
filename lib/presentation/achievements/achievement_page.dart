import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/domain/entities/achievements/achievement_short_entity.dart';
import 'package:custom_library/domain/repositories/achievement_repository.dart';
import 'package:custom_library/presentation/achievements/bloc/achievements_bloc.dart';
import 'package:custom_library/presentation/achievements/bloc/achievements_event.dart';
import 'package:custom_library/presentation/achievements/bloc/achievements_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

@RoutePage()
class AchievementPage extends StatefulWidget {
  const AchievementPage({super.key});

  @override
  State<AchievementPage> createState() => _AchievementPageState();
}

class _AchievementPageState extends State<AchievementPage> {
  final bloc = locator<AchievementsBloc>();

  late final ScrollController scrollController = ScrollController();

  late final _pagingController = PagingController<int, AchievementShortEntity>(
    getNextPageKey: (state) => state.lastPageIsEmpty ? null : state.nextIntPageKey,
    fetchPage: (pageKey) => locator<AchievementRepository>().getAchievementsShorts(page: pageKey, limit: 10).then(
          (result) => result.when(
            success: (value) => value,
            failure: (error) => [],
          ),
        ),
  );

  @override
  void initState() {
    super.initState();

    scrollController.addListener(() {
      if (bloc.state is! AchievementsLoading &&
          scrollController.position.pixels >= scrollController.position.maxScrollExtent - 100) {
        bloc.add(LoadAchievementsEvent(page: bloc.state.achievements.length ~/ 10));
      }
    });

    bloc.add(LoadAchievementsEvent());
  }

  Future<void> _onRefresh() {
    bloc.add(RefreshAchievementsEvent());

    return bloc.stream.any((state) => state is! AchievementsRefreshing);
  }

  Widget _buildLoader() {
    return Center(
      child: CircularProgressIndicator(),
    );
  }

  Widget _buildError(String message) {
    return Center(
      child: Text(message),
    );
  }

  Widget _buildPaginatedList(AchievementsState state) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollEndNotification &&
            notification.metrics.pixels >= notification.metrics.maxScrollExtent - 300) {
          bloc.add(LoadAchievementsEvent(page: state.achievements.length ~/ 10));
        }
        return true;
      },
      child: CustomScrollView(
        slivers: [
          CupertinoSliverRefreshControl(
            onRefresh: _onRefresh,
          ),
          for (int index = 0; index < state.achievements.length; index++)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  ListTile(
                    title: Text(state.achievements[index].name),
                    subtitle: Text(state.achievements[index].description),
                  ),
                  if (state is AchievementsLoading && index == state.achievements.length - 1)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 0),
                      child: Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 40 + MediaQuery.of(context).padding.bottom,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaginatedListWithController(AchievementsState state) {
    return CustomScrollView(
      controller: scrollController,
      slivers: [
        CupertinoSliverRefreshControl(
          onRefresh: _onRefresh,
        ),
        for (int index = 0; index < state.achievements.length; index++)
          SliverToBoxAdapter(
            child: Column(
              children: [
                ListTile(
                  title: Text(state.achievements[index].name),
                  subtitle: Text(state.achievements[index].description),
                ),
                if (state is AchievementsLoading && index == state.achievements.length - 1)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 0),
                    child: Center(child: CircularProgressIndicator()),
                  ),
              ],
            ),
          ),
        SliverToBoxAdapter(
          child: SizedBox(
            height: MediaQuery.of(context).padding.bottom,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Achievements'),
      ),
      body: BlocBuilder<AchievementsBloc, AchievementsState>(
        bloc: bloc,
        builder: (context, state) {
          if (state.achievements.isNotEmpty) {
            // return _buildPaginatedList(state);
            return _buildPaginatedListWithController(state);

            // return PagingListener(
            //   controller: _pagingController,
            //   builder: (context, state, fetchNextPage) {
            //     return PagedListView<int, AchievementShortEntity>(
            //       state: state,
            //       fetchNextPage: fetchNextPage,
            //       builderDelegate: PagedChildBuilderDelegate(
            //         newPageProgressIndicatorBuilder: (_) => Center(
            //           child: CircularProgressIndicator(
            //             color: Colors.green,
            //           ),
            //         ),
            //         itemBuilder: (context, item, index) => ListTile(
            //           title: Text(item.name),
            //           subtitle: Text(item.description),
            //         ),
            //       ),
            //     );
            //   },
            // );
          }

          return state.maybeMap(
            loading: (_) => _buildLoader(),
            error: (error) => _buildError(error.message),
            orElse: () => SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
