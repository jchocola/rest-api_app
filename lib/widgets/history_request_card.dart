import 'package:api_client/bloc/history_bloc.dart';
import 'package:api_client/bloc/home_bloc.dart';
import 'package:api_client/bloc/request_bloc.dart';
import 'package:api_client/core/constant/app_constant.dart';
import 'package:api_client/core/icons/app_icon.dart';
import 'package:api_client/data/model/request_model.dart';
import 'package:api_client/data/model/response_model.dart';
import 'package:elegant_notification/elegant_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class HistoryRequestCard extends StatelessWidget {
  const HistoryRequestCard({super.key, this.onTap, required this.requestModel});
  final void Function()? onTap;
  final RequestModel requestModel;
  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(
        motion: ScrollMotion(),
        children: [
          SlidableAction(
            // An action can be bigger than the others.
            // flex: 2,
            onPressed: (context) {
              context.read<RequestBloc>().add(
                RequestBlocEvent_make_request(requestModel: requestModel),
              );
            },
            // backgroundColor: Color(0xFF7BC043),
            // foregroundColor: Colors.white,
            icon: AppIcons.callIcon,
            label: 'Call',
          ),
          SlidableAction(
            // An action can be bigger than the others.
            // flex: 2,
            onPressed: (context) {
              // set re use request model
              context.read<HomeBloc>().add(
                HomeBlocEvent_set_reuse_request(request: requestModel),
              );

              // navigate pop
              context.pop();
            },
            // backgroundColor: Color(0xFF7BC043),
            // foregroundColor: Colors.white,
            icon: AppIcons.reuseIcon,
            label: 'Re-use',
          ),
          BlocListener<HistoryBloc, HistoryBlocState>(
            listener: (context, state) {
              if (state is HistoryBlocState_success) {
                ElegantNotification.success(description: Text(state.success)).show(context);
              }
            },
            child: SlidableAction(
              onPressed: (context) {
                context.read<HistoryBloc>().add(
                  HistoryBlocEvent_delete_request(requestModel: requestModel),
                );
              },
              //backgroundColor: Color(0xFF0392CF),
              // foregroundColor: Colors.white,
              icon: AppIcons.deleteIcon,
              label: 'Delete',
            ),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        child: ShadCard(
          width: double.infinity,
          title: Text(
            requestModel.url,
            maxLines: 2,
            style: AppConstant.titleCardStyle,
          ),
          description: Text(requestModel.createdAt.toString().substring(0, 16)),
          trailing: ShadBadge.secondary(
            child: Text(requestModel.httpMethod.name),
          ),
        ),
      ),
    );
  }
}
