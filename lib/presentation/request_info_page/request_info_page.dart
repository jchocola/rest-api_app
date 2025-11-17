import 'package:api_client/bloc/home_bloc.dart'
    show
        HomeBloc,
        HomeBlocState,
        HomeBlocState_Loaded,
        HomeBlocEvent_ChangeTabIndex;
import 'package:api_client/bloc/request_page_bloc.dart';
import 'package:api_client/bloc/response_page_bloc.dart';
import 'package:api_client/core/constant/app_constant.dart';
import 'package:api_client/main.dart';
import 'package:api_client/widgets/app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class RequestInfoPage extends StatelessWidget {
  const RequestInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(title: 'Request Details'),

      body: _buildBody(context),
    );
  }

  Widget _buildBody(context) {
    return Column(
      children: [
        _buildRequestBody(),
        _buildTabs(context),
        _buildContent(context),
      ],
    );
  }

  Widget _buildRequestBody() {
    return BlocBuilder<RequestPageBloc, RequestPageBlocState>(
      builder: (context, state) {
        if (state is RequestPageBlocState_loaded) {
          return Row(
            children: [
              // method selector
              Expanded(
                flex: 1,
                child: ShadButton.ghost(
                  child: Text(state.currentRequestModel.httpMethod.name ?? ''),
                ),
              ),
              // input fields
              const SizedBox(width: AppConstant.appPadding),
              Expanded(
                flex: 3,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SelectableText(state.currentRequestModel.url ?? ''),
                ),
              ),
            ],
          );
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  Widget _buildTabs(context) {
    return BlocBuilder<HomeBloc, HomeBlocState>(
      builder: (context, state) {
        if (state is HomeBlocState_Loaded) {
          return ShadTabs(
            //  controller: _tabsController,
            scrollable: true,
            onChanged: (value) {
              context.read<HomeBloc>().add(
                HomeBlocEvent_ChangeTabIndex(tabIndex: value),
              );
              logger.i('Selected tab: $value');
            },
            value: state.tabIndex,
            tabs: [
              ShadTab(
                value: AppConstant.tab_query,
                child: Center(child: Text('Query')),
              ),
              ShadTab(
                value: AppConstant.tab_headers,
                child: Center(child: Text('Headers')),
              ),
              // ShadTab(
              //   value: AppConstant.tab_auth,
              //   child: Center(child: Text('Auth')),
              // ),
              ShadTab(
                value: AppConstant.tab_body,
                child: Center(child: Text('Body')),
              ),
            ],
          );
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  Widget _buildContent(context) {
    return BlocBuilder<HomeBloc, HomeBlocState>(
      builder: (context, state) {
        if (state is HomeBlocState_Loaded) {
          switch (state.tabIndex) {
            case AppConstant.tab_query:
              return _buildQueryWidget(context);
            case AppConstant.tab_headers:
              return _buildHeadersWidget(context);
            case AppConstant.tab_body:
              return _buildBodyWidget(context);

            default:
              return Text('None');
          }
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  Widget _buildQueryWidget(context) {
    return BlocBuilder<RequestPageBloc, RequestPageBlocState>(
      builder: (context, state) {
        if (state is RequestPageBlocState_loaded) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  for (var key
                      in state.currentRequestModel.queryParameters.keys)
                    SelectableText(key),
                ],
              ),

              Column(
                children: [
                  for (var value
                      in state.currentRequestModel.queryParameters.values)
                    SelectableText(value),
                ],
              ),
            ],
          );

          //return Text(state.currentRequestModel.queryParameters.toString());
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  Widget _buildHeadersWidget(context) {
    return BlocBuilder<RequestPageBloc, RequestPageBlocState>(
      builder: (context, state) {
        if (state is RequestPageBlocState_loaded) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  for (var key in state.currentRequestModel.headers.keys) Text(key),
                ],
              ),

               Column(
                children: [
                  for (var value in state.currentRequestModel.headers.values) Text(value),
                ],
              ),
            ],
          );
          // return SelectableText(state.currentRequestModel.headers.toString());
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }

  Widget _buildBodyWidget(context) {
    return BlocBuilder<RequestPageBloc, RequestPageBlocState>(
      builder: (context, state) {
        if (state is RequestPageBlocState_loaded) {
          return SelectableText(state.currentRequestModel.body.toString());
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }
}
