import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../../../shared/configs/size_config.dart';
import '../../../../shared/extensions/context_parsing.dart';
import '../../../../shared/extensions/object_parsing.dart';
import '../../../../shared/widgets/app_bars/app_bar_widget.dart';
import '../../../../shared/widgets/loadings/list_loading_widget.dart';
import '../../../../shared/widgets/states/state_empty_widget.dart';
import '../../../../shared/widgets/states/state_error_widget.dart';
import '../../domain/entities/notification_entity.dart';
import '../cubit/notifications/notifications_cubit.dart';
import '../widgets/notification_item_widget.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  final _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void initState() {
    super.initState();

    _init();
  }

  void _init() {
    final notificationsState =
        BlocProvider.of<NotificationsCubit>(context).state;
    if (notificationsState is! NotificationsLoaded) {
      _onGetNotifications();
    }
  }

  Future<void> _onGetNotifications() async {
    await BlocProvider.of<NotificationsCubit>(context).getNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget.defaultAppBar(
        context: context,
        title: context.locale.notifications,
      ),
      body: SmartRefresher(
        onRefresh: _onRefresh,
        controller: _refreshController,
        enablePullUp: true,
        enablePullDown: true,
        header: const ClassicHeader(
          height: 30,
          refreshingText: 'Loading',
          refreshingIcon: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(Colors.grey),
            ),
          ),
          completeIcon: Icon(
            Icons.done,
            color: Colors.grey,
          ),
          completeText: 'Refresh Completed',
        ),
        onLoading: _onLoadMoreNotifications,
        footer: ClassicFooter(
          loadStyle: LoadStyle.ShowWhenLoading,
          onClick: () {
            _refreshController.requestLoading();
          },
          height: 30,
          failedText: '${context.locale.loadFailed}!',
          canLoadingText: context.locale.releaseToLoadMore,
          noDataText: context.locale.allDataHaveBeenLoaded,
          idleText: context.locale.pullUpLoad,
          loadingText: '${context.locale.loading}...',
          loadingIcon: const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation(
                Colors.grey,
              ),
            ),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SizeConfig.horizontalPadding,
          ),
          child: BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (context, state) {
              if (state is NotificationsLoaded) {
                if (state.notifications.isEmpty) {
                  return const StateEmptyWidget();
                }

                return ListView.separated(
                  itemCount: state.notifications.length,
                  shrinkWrap: true,
                  primary: false,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) {
                    return const Divider(
                      height: 5,
                      thickness: 0.5,
                    );
                  },
                  itemBuilder: (context, index) {
                    final notification = state.notifications[index];

                    return NotificationItemWidget(
                      notification: notification,
                    );
                  },
                );
              } else if (state is NotificationsError) {
                return StateErrorWidget(
                  title: context.locale.failed(
                    context.locale.getProducts,
                  ),
                  description: state.error.message,
                );
              }

              return const ListLoadingWidget();
            },
          ),
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    try {
      await _onRefreshGetNotifications();

      _refreshController.refreshCompleted();
    } catch (error) {
      _refreshController.refreshFailed();
    }
  }

  Future<void> _onRefreshGetNotifications() async {
    try {
      final state = BlocProvider.of<NotificationsCubit>(context).state;

      if (state is NotificationsLoaded) {
        // if state is loaded, get notifications and set loaded state
        final result =
            await BlocProvider.of<NotificationsCubit>(context).loadMore(
          lastProductId: null,
        );

        // set state
        BlocProvider.of<NotificationsCubit>(context).setState(
          NotificationsLoaded(
            notifications: result,
            limit: BlocProvider.of<NotificationsCubit>(context).limit,
            lastProductId: result.isEmpty ? null : result.last.id,
          ),
        );
      } else {
        // init get notificaations
        await _onGetNotifications();
      }
    } catch (_) {
      rethrow;
    }
  }

  Future<void> _onLoadMoreNotifications() async {
    try {
      final notifications = await _onLoadMoreGetNotifications();

      if (notifications == null) {
        // if null, stop process
        return;
      }

      if (notifications.isEmpty) {
        _refreshController.loadNoData();
      } else {
        _refreshController.loadComplete();
      }
    } catch (_) {
      _refreshController.loadFailed();
    }
  }

  Future<List<NotificationEntity>?> _onLoadMoreGetNotifications() async {
    try {
      final state = BlocProvider.of<NotificationsCubit>(context).state;

      List<NotificationEntity>? notifications;
      if (state is NotificationsLoaded) {
        notifications =
            await BlocProvider.of<NotificationsCubit>(context).loadMore(
          lastProductId: state.lastProductId,
        );

        if (notifications.isNotEmpty) {
          // set state
          BlocProvider.of<NotificationsCubit>(context).setState(
            NotificationsLoaded(
              notifications: state.notifications + notifications,
              limit: BlocProvider.of<NotificationsCubit>(context).limit,
              lastProductId:
                  notifications.isEmpty ? null : notifications.last.id,
            ),
          );
        }
      }

      return notifications;
    } catch (_) {
      rethrow;
    }
  }
}
