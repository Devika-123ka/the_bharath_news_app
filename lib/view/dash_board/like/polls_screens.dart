import 'package:flutter/material.dart';
import 'package:jiffy/jiffy.dart';
import 'package:provider/provider.dart';
import 'package:the_bharat_news_app/view_model/get_my_polls_viewmodel.dart';
import '../../../common/constants/image_constants.dart';
import '../../widget/polls_component.dart';
import '../../../core/api_mixin.dart';

class PollScreens extends StatelessWidget with BaseContextHelpers {
  const PollScreens({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final pollsviewmodel=Provider.of<PollsViewModel>(context);
    return RefreshIndicator(
 onRefresh: () {
          return pollsviewmodel.getMyPolls();
        },
        child: pollsviewmodel.pollsList.isEmpty
            ? Center(
                child: Text('No polls'),
              )
       :ListView.builder(
          itemCount:pollsviewmodel.pollsList.length,
          itemBuilder: (context, index) {
            final obj = pollsviewmodel.pollsList[index];
            return 
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: PollsComponent(
                      notificationTitle: obj.newsPost?.title??'',
                      writerName: obj.newsPost?.user?.displayName??"",
                      gallery: obj.newsPost?.thumbNail??"",
                      bottomLiftRadius: Radius.circular(0),
                      bottomRightRadius: Radius.circular(0),
                      activemaybecount:obj.newsPost?.maybeVotesCount??0 ,
                      activenocount: obj.newsPost?.noVotesCount??0,
                      activeyescount:obj.newsPost?.yesVotesCount??0 ,
                      postedtime:Jiffy.parse(obj.newsPost?.createdAt ?? '').fromNow() ,
                      timeicon:ImageConstants.clockpng,
                      useropinionlogo:ImageConstants.clockpng, 
                      useropininontext: 'ok',
                    ),
                );
              
    
            
          }),
    );
  }
}
