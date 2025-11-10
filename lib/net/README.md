网络请求步骤：
1：bean文件夹下创建实体类，并通过命令行 {dart pub run build_runner build} 生成序列化模版代码；
2：在[normal_client.dart](normal_client.dart)
文件中创建请求，请求防范请参考retrofit框架 https://github.com/trevorwang/retrofit.dart
3：方法生成后使用命令 dart pub run build_runner build
4：调用方法

```     
 Api.post((client) {
               return client.devicesLogin();
      }).then((user) {
        if (user!=null) {
          print('${user.toString()}');
          UserCenter.instance.setUser(user);
          //todo 这儿需要更新用户信息后，看是否填写过信息了，如果填过了，直接跳转到主界面
          Get.offNamed(Routes.home);
        }
      }).catchError((e) {
        print('${e.toString()}');
      });
```

或者

```      
Api.instance.client.devicesLogin().then((user) {}).catchError((e) {});
```

建议使用第一种，因为里边后边可能有统一的结果处理