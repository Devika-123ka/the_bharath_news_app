import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../view_model/sample_viewmodel.dart';

class SampleScreen extends StatelessWidget {
  const SampleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<SampleViewModel>(context);
    return Scaffold(
      body: ListView.builder(
          itemCount:viewModel.details?.data?.length ?? 0,
          itemBuilder: (BuildContext context, index) {
            final userobj = viewModel.details?.data?[index];
            return Card(
              child: Column(
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Image.network(userobj?.avatar ?? ""),
                      ),
                      Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              Text("${userobj?.id ?? ""}"),
                              Text(
                                userobj?.email ?? ""
                              ),
                              Text(userobj?.firstname ?? ""),
                              Text(userobj?.lastnaame ?? ""),
                            ],
                          )),
                    ],
                  ),
                ],
              ),
            );
          }),
    );
  }
}