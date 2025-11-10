class ALiYunOssBean {
  final String? AccessKeyId;
  final String? AccessKeySecret;
  final String? Expiration;
  final String? SecurityToken;

  ALiYunOssBean({
    this.AccessKeyId,
    this.AccessKeySecret,
    this.Expiration,
    this.SecurityToken,
  });

  factory ALiYunOssBean.fromJson(Map<String, dynamic> json) {
    return ALiYunOssBean(
      AccessKeyId: json['AccessKeyId'] as String?,
      AccessKeySecret: json['AccessKeySecret'] as String?,
      Expiration: json['Expiration'] as String?,
      SecurityToken: json['SecurityToken'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
    'AccessKeyId': AccessKeyId,
    'AccessKeySecret': AccessKeySecret,
    'Expiration': Expiration,
    'SecurityToken': SecurityToken,
  };
}
