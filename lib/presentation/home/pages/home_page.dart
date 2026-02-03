import 'package:auto_route/auto_route.dart';
import 'package:custom_library/core/di/locator.dart';
import 'package:custom_library/core/extensions/custom_theme_extension.dart';
import 'package:custom_library/core/router/app_router.gr.dart';
import 'package:custom_library/domain/entities/ticker/ticker_entity.dart';
import 'package:custom_library/presentation/home/cubit/home_cubit.dart';
import 'package:custom_library/presentation/home/cubit/home_state.dart';
import 'package:custom_library/presentation/home/widgets/floating_button.dart';
import 'package:custom_library/presentation/home/widgets/ticker_tail.dart';
import 'package:custom_library/presentation/widgets/custom_alert_dialog.dart';
import 'package:custom_library/presentation/widgets/custom_progress_indicator.dart';
import 'package:custom_refresh_indicator/custom_refresh_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

@RoutePage()
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = IndicatorController();

  final _homeCubit = locator<HomeCubit>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildHeader() {
    return Container(
      height: 78.r,
      padding: EdgeInsets.symmetric(horizontal: 24.r),
      child: Row(
        children: [
          Center(
            child: Text(
              'Your tickers',
              style: context.textStyles.subtitleL.copyWith(fontSize: 30.sp),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSeparator() {
    return Divider(
      endIndent: 16.r,
      indent: 16.r,
      height: 1,
      color: context.colors.mainTone400,
      thickness: 1,
    );
  }

  Widget _buildTicker(TickerEntity ticker) {
    return TickerTail.fromTicker(
      ticker: ticker,
      onStartTap: () {},
      onDeleteTicker: () => _homeCubit.deleteTicker(ticker.id),
      onEditTicker: () {},
      onViewTicker: () {},
      onTap: () => CustomAlertDialog.show(
        context: context,
        title: 'Start ticker',
        content: 'Are you sure you want to start ${ticker.name}?',
        confirmText: 'Yes',
        cancelText: 'No',
        onConfirm: () => context.router.push(ActiveTickerRoute(entity: ticker)),
      ),
    );
  }

  Widget _buildBody(List<TickerEntity> tickers) {
    if (tickers.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'No tickers yet',
              style: context.textStyles.subtitleL.copyWith(
                fontSize: 20.sp,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Create your first ticker 😎',
              style: context.textStyles.bodyL.copyWith(
                fontSize: 16.sp,
              ),
            ),
            SizedBox(height: 100.h),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewPaddingOf(context).bottom + 60,
      ),
      itemCount: tickers.length,
      separatorBuilder: (_, __) => _buildSeparator(),
      itemBuilder: (_, index) => _buildTicker(
        tickers[index],
      ),
    );
  }

  void tickersListener(BuildContext context, HomeState state) {
    state.whenOrNull(
      activeTicker: (activeTicker) => context.router.push(
        ActiveTickerRoute(entity: activeTicker),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
          bottom: 16.r,
        ),
        child: SizedBox.square(
          dimension: 64.r,
          child: FloatingButton(
            onPressed: () => context.router.push(AddTickerRoute()),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: BlocConsumer<HomeCubit, HomeState>(
                listener: tickersListener,
                bloc: _homeCubit,
                builder: (context, state) {
                  return state.when(
                    loading: () => CustomProgressIndicator(),
                    activeTicker: (_) => CustomProgressIndicator(),
                    error: () => const Center(
                      child: Text('Error'),
                    ),
                    success: _buildBody,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
