/// postLink : "https://redd.it/1m0rrtw"
/// subreddit : "memes"
/// title : "Is it in yet?"
/// url : "https://i.redd.it/g7k1t630e3df1.png"
/// nsfw : false
/// spoiler : false
/// author : "Particular_Yam4243"
/// ups : 15769
/// preview : ["https://preview.redd.it/g7k1t630e3df1.png?width=108&crop=smart&auto=webp&s=0cab440157be21f8c093db878035aab8fb598606","https://preview.redd.it/g7k1t630e3df1.png?width=216&crop=smart&auto=webp&s=9ae918ab54c66103f8bdbf5a6deb87a951904498","https://preview.redd.it/g7k1t630e3df1.png?width=320&crop=smart&auto=webp&s=56833ceb3ca18403e6572753516c92453c399add","https://preview.redd.it/g7k1t630e3df1.png?width=640&crop=smart&auto=webp&s=14dab803cec9d720f4b777ceecb748ecf3a59b84","https://preview.redd.it/g7k1t630e3df1.png?width=960&crop=smart&auto=webp&s=b798926134274645aa9ccbeabd803e7968f939fe","https://preview.redd.it/g7k1t630e3df1.png?width=1080&crop=smart&auto=webp&s=d0ca7035506e760d034667076722bd60bae53e3c"]

class MemeModel {
  MemeModel({
    String? postLink,
    String? subreddit,
    String? title,
    String? url,
    bool? nsfw,
    bool? spoiler,
    String? author,
    num? ups,
    List<String>? preview,}){
    _postLink = postLink;
    _subreddit = subreddit;
    _title = title;
    _url = url;
    _nsfw = nsfw;
    _spoiler = spoiler;
    _author = author;
    _ups = ups;
    _preview = preview;
  }

  MemeModel.fromJson(dynamic json) {
    _postLink = json['postLink'];
    _subreddit = json['subreddit'];
    _title = json['title'];
    _url = json['url'];
    _nsfw = json['nsfw'];
    _spoiler = json['spoiler'];
    _author = json['author'];
    _ups = json['ups'];
    _preview = json['preview'] != null ? json['preview'].cast<String>() : [];
  }
  String? _postLink;
  String? _subreddit;
  String? _title;
  String? _url;
  bool? _nsfw;
  bool? _spoiler;
  String? _author;
  num? _ups;
  List<String>? _preview;
  MemeModel copyWith({  String? postLink,
    String? subreddit,
    String? title,
    String? url,
    bool? nsfw,
    bool? spoiler,
    String? author,
    num? ups,
    List<String>? preview,
  }) => MemeModel(  postLink: postLink ?? _postLink,
    subreddit: subreddit ?? _subreddit,
    title: title ?? _title,
    url: url ?? _url,
    nsfw: nsfw ?? _nsfw,
    spoiler: spoiler ?? _spoiler,
    author: author ?? _author,
    ups: ups ?? _ups,
    preview: preview ?? _preview,
  );
  String? get postLink => _postLink;
  String? get subreddit => _subreddit;
  String? get title => _title;
  String? get url => _url;
  bool? get nsfw => _nsfw;
  bool? get spoiler => _spoiler;
  String? get author => _author;
  num? get ups => _ups;
  List<String>? get preview => _preview;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['postLink'] = _postLink;
    map['subreddit'] = _subreddit;
    map['title'] = _title;
    map['url'] = _url;
    map['nsfw'] = _nsfw;
    map['spoiler'] = _spoiler;
    map['author'] = _author;
    map['ups'] = _ups;
    map['preview'] = _preview;
    return map;
  }

}