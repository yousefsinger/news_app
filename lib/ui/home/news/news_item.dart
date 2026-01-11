import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/ui/wedgits/article_bottom_sheet.dart';
import 'package:news_appp/utils/app_styles.dart';
import 'package:timeago/timeago.dart' as timeago;
class NewsItem extends StatefulWidget {
   NewsItem({super.key, required this.news});
News news;

  @override
  State<NewsItem> createState() => _NewsItemState();
}

class _NewsItemState extends State<NewsItem> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: (){
        showArticleBottomSheet();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: height *0.01,horizontal:width* 0.03),
        padding: EdgeInsets.symmetric(vertical: height *0.01,horizontal:width* 0.02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Theme.of(context).indicatorColor,width: 2)
        ),
          // Image.network(widget.news.urlToImage ??'',fit: BoxFit.fill,)
        child: Column(
          children: [
            SizedBox(height: height *0.2,
                width: double.infinity,
                child: ClipRRect(borderRadius: BorderRadius.circular(16),
                    child:CachedNetworkImage(
                      imageUrl: widget.news.urlToImage??'',fit: BoxFit.cover,
                      progressIndicatorBuilder: (context, url, downloadProgress) =>
                          Center(child: CircularProgressIndicator(value: downloadProgress.progress)),
                      errorWidget: (context, url, error) => Icon(Icons.error,size: 50,),
                    ), )),
            Text(widget.news.title??'',style: Theme.of(context).textTheme.labelLarge,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'By : ${widget.news.author == null
                      ? ''
                      : widget.news.author!.length > 5
                      ? widget.news.author!.substring(0, 5)
                      : widget.news.author!}',
                  style: AppStyles.medium12Gray,
                ),
                Text(timeago.format(
                  DateTime.parse(widget.news.publishedAt ?? DateTime.now().toString()),
                  // locale: AppLocalizations.of(context)!.localeName, // ar or en automatically
                ),style: AppStyles.medium12Gray,),

              ],
            )
          ],
        ),
      ),
    );
  }

  void showArticleBottomSheet() {
    showModalBottomSheet(context: context,
        builder: (context)=>ArticleBottomSheet(news: widget.news,));
  }
}
