import 'package:flutter/animation.dart';
import 'package:get/get.dart';
import 'package:mika/view/commemorate/commemorate_add_edit_view.dart';
import 'package:mika/view/common/photo_view.dart';
import 'package:mika/view/diary/create/create_diary_view.dart';
import 'package:mika/view/diary/details/details_diary_view.dart';
import 'package:mika/view/drip/drip_detail_view.dart';
import 'package:mika/view/drip/drip_home_view.dart';
import 'package:mika/view/drip/drip_main_view.dart';
import 'package:mika/view/fish_store/view.dart';
import 'package:mika/view/mail/details/mail_details_view.dart';
import 'package:mika/view/mail/mail_view.dart';
import 'package:mika/view/main/main/idcar/id_car_view.dart';
import 'package:mika/view/main/other/egg/view.dart';
import 'package:mika/view/main/other/grow_up/view.dart';
import 'package:mika/view/mappage/view.dart';
import 'package:mika/view/mine/mine_a_view.dart';
import 'package:mika/view/mine/mine_about_us_view.dart';
import 'package:mika/view/mine/mine_account_security_view.dart';
import 'package:mika/view/mine/mine_info_view.dart';
import 'package:mika/view/mine/mine_log_out_user_view.dart';
import 'package:mika/view/mine/mine_match_release_view.dart';
import 'package:mika/view/mine/mine_music_view.dart';
import 'package:mika/view/mine/mine_permission_p_view.dart';
import 'package:mika/view/mine/mine_permission_privacy_view.dart';
import 'package:mika/view/mine/test_page/view.dart';
import 'package:mika/view/phone/view.dart';
import 'package:mika/view/tacit/actAndGuess/view.dart';
import 'package:mika/view/tacit/sayAndGuess/otherPage/SayAndGuessCreatePage.dart';
import 'package:mika/view/transition/transition_view.dart';
import 'package:mika/view/webview/webview_view.dart';
import 'package:mika/view/weeklyContest/decoration/view.dart';
import 'package:mika/view/witch_poison/view.dart';

import '../view/already/month/Jigsaw/already_month_jigsaw_view.dart';
import '../view/already/month/album/already_month_album_view.dart';
import '../view/already/month/gift/alread_month_open_gift_view.dart';
import '../view/already/month/music/already_month_music_view.dart';
import '../view/already/month/photo/already_month_photo_view.dart';
import '../view/already/month/video/already_month_video_view.dart';
import '../view/already/week/book/already_week_book_view.dart';
import '../view/already/week/music/already_week_music_view.dart';
import '../view/already/week/wish/already_week_wish_view.dart';
import '../view/browse/browse_view.dart';
import '../view/comic/comic_view.dart';
import '../view/commemorate/commemorate_a_view.dart';
import '../view/commemorate/commemorate_model_select_view.dart';
import '../view/contact/contact_view.dart';
import '../view/contact/data/widget/chat_day_info_dialog.dart';
import '../view/dayqa/answer/day_qa_answer_view.dart';
import '../view/dayqa/mainn/day_qa_main_not_view.dart';
import '../view/dayqa/mainy/day_qa_main_have_view.dart';
import '../view/diary/calendar/calendar_view.dart';
import '../view/diary/create/select_diary_view.dart';
import '../view/drip/drip_create_view.dart';
import '../view/drip/drip_photo_view.dart';
import '../view/drip/drip_upload_view.dart';
import '../view/game/brainSprint/brain_sprint_view.dart';
import '../view/game/guessphrase/guess_phrase_view.dart';
import '../view/game/memeTheater/meme_theater_view.dart';
import '../view/game/networkImagesChallenge/network_images_challenge_view.dart';
import '../view/game/turn/turn_view.dart';
import '../view/img_crop/img_crop_view.dart';
import '../view/information/information_view.dart';
import '../view/informationModify/information_modify_view.dart';
import '../view/login/login_view.dart';
import '../view/mail/details/gift/mail_detais_gift_view.dart';
import '../view/main/main/view.dart';
import '../view/main/other/baby/view.dart';
import '../view/main/other/bind_success.dart';
import '../view/marketing/marketing_main.dart';
import '../view/marketing/submit/marketing_submit_view.dart';
import '../view/new_image_detail/view.dart';
import '../view/shower/shower_view.dart';
import '../view/splash/splash_view.dart';
import '../view/tacit/actAndGuess/act_detail_result_page/view.dart';
import '../view/tacit/actAndGuess/otherPage/ActTypeSelectPage.dart';
import '../view/tacit/actAndGuess/otherPage/ActWordSelectPage.dart';
import '../view/tacit/qa/answer/qa_answer_view.dart';
import '../view/tacit/qa/complete/qa_grading_papers_complete_view.dart';
import '../view/tacit/qa/edit/qa_edit_view.dart';
import '../view/tacit/qa/qa_main_view.dart';
import '../view/tacit/qa/set/qa_set_question_view.dart';
import '../view/tacit/sayAndGuess/act_detail_result_page/view.dart';
import '../view/tacit/sayAndGuess/view.dart';
import '../view/tacit/tacit_view.dart';
import '../view/tacit/whatTheDoodle/answer/what_the_doodle_answer_view.dart';
import '../view/tacit/whatTheDoodle/complete/painting_complete_view.dart';
import '../view/tacit/whatTheDoodle/set/painting/what_the_doodle_painting_view.dart';
import '../view/tacit/whatTheDoodle/set/selectNum/what_the_doodle_select_num_view.dart';
import '../view/tacit/whatTheDoodle/set/set/what_the_doodle_set_view.dart';
import '../view/timemachine/home/time_machine_home_view.dart';
import '../view/timemachine/main/time_machine_main_view.dart';
import '../view/weeklyContest/make/make_view.dart';
import '../view/weeklyContest/make_loop/make_loop_view.dart';
import '../view/weeklyContest/weekly_contest_main_view.dart';
import 'Routes.dart';

//统一下页面切换动画，如果有特殊页面需要修改动画，可单独传递参数
class NormalGetPage extends GetPage {
  NormalGetPage({
    required super.name,
    required super.page,
    super.transition = Transition.rightToLeft,
    super.transitionDuration = const Duration(milliseconds: 250),
    super.curve = Curves.easeInOut,
    super.opaque = true,
    super.popGesture = true,
  });
}

abstract class AppPages {
  static final pages = [
    NormalGetPage(
      name: Routes.splash,
      page: () => SplashPage(),
      transition: Transition.fadeIn,
    ),
    NormalGetPage(
      name: Routes.home,
      page: () => MainPagePage(),
      // transition: Transition.fadeIn,
    ),
    NormalGetPage(
      name: Routes.contact,
      page: () => ContactPage(),
    ),
    NormalGetPage(
      name: Routes.contactDayInfoPage,
      page: () => ChatDayInfoDialog(),
    ),
    NormalGetPage(
      name: Routes.commemorate,
      page: () => CommemoratePage(),
    ),
    NormalGetPage(
      name: Routes.commemorateSelectModelPage,
      page: () => CommemorateSelectModelPage(),
    ),
    NormalGetPage(
      name: Routes.commemorateAddEditPage,
      page: () => CommemorateAddEditPage(),
    ),
    NormalGetPage(
      name: Routes.mine,
      page: () => MinePage(),
    ),
    NormalGetPage(
      name: Routes.mineAbout,
      page: () => MineAboutUsPage(),
    ),
    NormalGetPage(
      name: Routes.minePermissionPrivacy,
      page: () => MinePermissionPage(),
    ),
    NormalGetPage(
      name: Routes.mineMusic,
      page: () => MineMusicPage(),
    ),
    NormalGetPage(
      name: Routes.minePermissionP,
      page: () => MinePermissionPPage(),
    ),
    NormalGetPage(
      name: Routes.mineAccountSecurityPage,
      page: () => MineAccountSecurityPage(),
    ),
    NormalGetPage(
      name: Routes.mineMatchReleasePage,
      page: () => MineMatchReleasePage(),
    ),
    NormalGetPage(
      name: Routes.mineLogOutUser,
      page: () => MineLogOutUserPage(),
    ),
    NormalGetPage(
      name: Routes.browse,
      page: () => BrowsePage(),
    ),
    NormalGetPage(
      name: Routes.login,
      page: () => LoginPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 1500),
    ),
    NormalGetPage(name: Routes.information, page: () => InformationPage()),
    NormalGetPage(
        name: Routes.informationModify, page: () => InformationModifyPage()),
    NormalGetPage(name: Routes.dripMain, page: () => DripMainPage()),
    NormalGetPage(name: Routes.dripCreate, page: () => DripCreatePage()),
    NormalGetPage(name: Routes.dripDetail, page: () => DripDetailPage()),
    NormalGetPage(name: Routes.webview, page: () => WebviewPage()),
    NormalGetPage(name: Routes.dripUpload, page: () => DripUploadPage()),
    NormalGetPage(name: Routes.dripPhoto, page: () => DripPhotoPage()),
    NormalGetPage(name: Routes.transition, page: () => TransitionPage()),
    NormalGetPage(name: Routes.photoView, page: () => PhotoViewPage()),
    NormalGetPage(name: Routes.photoViewNew, page: () => NewImageDetailPage()),
    NormalGetPage(name: Routes.createDiary, page: () => CreateDiaryPage()),
    NormalGetPage(name: Routes.detailsDiary, page: () => DetailsDiaryPage(), popGesture: false),
    NormalGetPage(name: Routes.qaMain, page: () => QaMainPage()),
    NormalGetPage(name: Routes.qaSetQuestion, page: () => QaSetQuestionPage()),
    NormalGetPage(name: Routes.qaEditQuestion, page: () => QaEditPage()),
    NormalGetPage(name: Routes.qaAnswer, page: () => QaAnswerPage()),
    NormalGetPage(
        name: Routes.qaComplete, page: () => QaGradingPapersCompletePage()),
    NormalGetPage(name: Routes.selectDiary, page: () => SelectDiaryPage(), popGesture: false),
    NormalGetPage(name: Routes.mail, page: () => MailPage()),
    NormalGetPage(name: Routes.mailDetails, page: () => MailDetailsPage()),
    NormalGetPage(name: Routes.mailDetaisGiftPage, page: () => MailDetaisGiftPage()),
    NormalGetPage(name: Routes.dayQaMainNot, page: () => DayQaMainNotPage()),
    NormalGetPage(name: Routes.dayQaAnswer, page: () => DayQaAnswerPage()),
    NormalGetPage(name: Routes.dayQaMainHave, page: () => DayQaMainHavePage()),
    NormalGetPage(name: Routes.phonePage, page: () => PhonePage()),
    NormalGetPage(name: Routes.idCar, page: () => IdCarPage()),
    NormalGetPage(name: Routes.comic, page: () => ComicPage()),
    NormalGetPage(name: Routes.mineInfo, page: () => MineInfoPage()),
    NormalGetPage(
        name: Routes.timeMachineMain, page: () => TimeMachineMainPage()),
    NormalGetPage(
        name: Routes.timeMachineHome, page: () => TimeMachineHomePage()),
    NormalGetPage(name: Routes.homeMatch, page: () => BindSuccessPage(), transition: Transition.fadeIn),
    NormalGetPage(name: Routes.turn, page: () => TurnPage()),
    NormalGetPage(name: Routes.guessPhrase, page: () => GuessPhrasePage()),
    NormalGetPage(name: Routes.brainSprintPage, page: () => BrainSprintPage()),
    NormalGetPage(name: Routes.networkImagesChallengePage, page: () => NetworkImagesChallengePage()),
    NormalGetPage(name: Routes.memeTheaterPage, page: () => MemeTheaterPage()),
    NormalGetPage(name: Routes.shower, page: () => ShowerPage()),
    NormalGetPage(name: Routes.dripHome, page: () => DripHomePage()),
    NormalGetPage(name: Routes.eggPage, page: () => EggPage()),
    NormalGetPage(name: Routes.babyPage, page: () => BabyPage()),
    NormalGetPage(name: Routes.growUp, page: () => GrowUpPage()),
    NormalGetPage(name: Routes.fishStore, page: () => FishStorePage()),
    NormalGetPage(name: Routes.calendarPage, page: () => CalendarPage(), popGesture: false),
    NormalGetPage(name: Routes.tacitPage, page: () => TacitPage()),
    NormalGetPage(name: Routes.actAndGuess, page: () => ActAndGuessPage()),
    NormalGetPage(name: Routes.actAndGuessDetailResult, page: () => ActDetailResultPagePage()),
    NormalGetPage(name: Routes.sayAndGuessDetailResult, page: () => SayAndGuessDetailResultPagePage()),
    NormalGetPage(name: Routes.actAndGuessTypeSelect, page: () => ActTypeSelectPage()),
    NormalGetPage(name: Routes.actAndGuessWordSelect, page: () => ActWordSelectPage()),
    NormalGetPage(name: Routes.whatTheDoodleSelectNumPage, page: () => WhatTheDoodleSelectNumPage()),
    NormalGetPage(name: Routes.whatTheDoodleSetPage, page: () => WhatTheDoodleSetPage()),
    NormalGetPage(name: Routes.whatTheDoodlePaintingPage, page: () => WhatTheDoodlePaintingPage()),
    NormalGetPage(name: Routes.whatTheDoodleAnswerPage, page: () => WhatTheDoodleAnswerPage()),
    NormalGetPage(name: Routes.paintingCompletePage, page: () => PaintingCompletePage()),
    NormalGetPage(name: Routes.witchPoison, page: () => WitchPoisonPage()),
    NormalGetPage(name: Routes.marketingMain, page: () => MarketingMain()),
    NormalGetPage(name: Routes.marketingSubmit, page: () => MarketingSubmitPage()),
    NormalGetPage(name: Routes.alreadyWeekMusicPage, page: () => AlreadyWeekMusicPage(), popGesture: false),
    NormalGetPage(
        name: Routes.alreadyWeekBookPage,
        page: () => AlreadyWeekBookPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),
    NormalGetPage(
        name: Routes.alreadyWeekWishPage,
        page: () => AlreadyWeekWishPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),

    NormalGetPage(name: Routes.alreadyMonthMusicPage, page: () => AlreadyMonthMusicPage(), popGesture: false),
    NormalGetPage(
        name: Routes.alreadyMonthVideoPage,
        page: () => AlreadyMonthVideoPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),
    NormalGetPage(
        name: Routes.alreadyMonthAlbumPage,
        page: () => AlreadyMonthAlbumPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),
    NormalGetPage(
        name: Routes.alreadyMonthPhotoPage,
        page: () => AlreadyMonthPhotoPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),
    NormalGetPage(
        name: Routes.alreadyMonthJigsawPage,
        page: () => AlreadyMonthJigsawPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),
    NormalGetPage(
        name: Routes.alreadMonthOpenGiftPage,
        page: () => AlreadMonthOpenGiftPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 500),
        popGesture: false
    ),

    NormalGetPage(
        name: Routes.sayAndGuessCreate,
        page: () => SayAndGuessCreatePage(),
    ),

    NormalGetPage(
        name: Routes.sayAndGuessPage,
        page: () => SayAndGuessPage(),
    ),

    NormalGetPage(name: Routes.imgCropPage, page: () => ImgCropPage()),
    NormalGetPage(name: Routes.weeklyContestMainPage, page: () => WeeklyContestMainPage()),
    NormalGetPage(
        name: Routes.weeklyContestMakePage,
        page: () => MakePage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 600),
        popGesture: false
    ),

    NormalGetPage(
        name: Routes.weeklyContestMakeLoopPage,
        page: () => MakeLoopPage(),
        transition: Transition.fadeIn,
        transitionDuration: const Duration(milliseconds: 600),
        popGesture: false
    ),

    NormalGetPage(name: Routes.weeklyDecoration, page: () => DecorationPage()),
    NormalGetPage(name: Routes.mapPage, page: () => MapPage()),
    NormalGetPage(name: Routes.testPage, page: () => TestPage()),
  ];
}
