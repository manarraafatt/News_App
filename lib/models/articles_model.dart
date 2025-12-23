class ArticlesModel {
  final String? image;
  final String title;
  final String? subTitle;
  final String url;

  ArticlesModel( {required this.url,required this.image, required this.title, required this.subTitle});

  factory ArticlesModel.fromjson(json){
    return ArticlesModel(
          image: json["urlToImage"],
          title: json["title"],
          subTitle: json["description"],
          url: json["url"]
        );
  }
}