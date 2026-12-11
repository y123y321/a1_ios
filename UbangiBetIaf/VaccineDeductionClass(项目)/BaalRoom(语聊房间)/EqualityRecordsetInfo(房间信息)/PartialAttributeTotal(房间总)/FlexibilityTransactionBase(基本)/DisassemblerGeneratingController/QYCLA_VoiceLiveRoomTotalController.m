
#import "QYCLA_VoiceLiveRoomTotalController.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomTotalDetailModel.h"

@interface QYCLA_VoiceLiveRoomTotalController ()
@property(nonatomic, strong) UILabel *allLab;

@property(nonatomic, strong) UILabel *today_Lab;
@property(nonatomic, strong) UILabel *yesterday_Lab;
@property(nonatomic, strong) UILabel *today_time_Lab;
@property(nonatomic, strong) UILabel *yesterday_time_Lab;


@property(nonatomic, strong) UILabel *center_time_Lab;
@property(nonatomic, strong) UILabel *month_Lab;

@property(nonatomic, strong) UIScrollView *mainScrollView;


@property(nonatomic, strong) YZEVoiceRoomLiveMonthIncomeModel *todayModel;

@property(nonatomic, strong) NSDate *reqData;
@property(nonatomic, copy) NSString *nowMonth;
@end

@implementation QYCLA_VoiceLiveRoomTotalController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间流水";
    self.reqData = [NSDate date];
    self.nowMonth = [[NSString qyFunc_getCurrentTimeStamp] qyFunc_returnDateFromTimeStampByDateFormat:@"MM"];


    [self setupView];
    [self reloadData];
    self.view.backgroundColor = kBackgroundColor;
}

- (void)setupView {
    UIScrollView *scriView = [UIScrollView new];
    [self.view addSubview:scriView];
    self.mainScrollView = scriView;
    [scriView whc_AutoSize:0 top:kNavigationBarHeight right:0 bottom:0];
    
    UILabel *lab1 = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab1.text = [NSString stringWithFormat:@"总收益（%@）",kCoinName];
    
    
    UILabel *lab2 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(32)];
    lab2.text = @"0";


    self.allLab = lab2;
    
    UIImage *bgImg = [UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMakeSame(kScaleWidth(12));
        corner.fillColor = kThemeColor;
    } size:CGSizeMake(kScaleWidth(343), kScaleWidth(90))];
    UIImageView *img1 = [[UIImageView alloc]initWithImage:bgImg];
    UIImageView *img2 = [[UIImageView alloc]initWithImage:bgImg];
    
    UILabel *lab3 = [UILabel new];
    lab3.numberOfLines = 0;
    lab3.textAlignment = NSTextAlignmentCenter;
    UILabel *lab4 = [UILabel new];
    lab4.numberOfLines = 0;
    lab4.textAlignment = NSTextAlignmentCenter;
    UILabel *lab5 = [UILabel new];
    lab5.numberOfLines = 0;
    lab5.textAlignment = NSTextAlignmentCenter;
    UILabel *lab6 = [UILabel new];
    lab6.numberOfLines = 0;
    lab6.textAlignment = NSTextAlignmentCenter;
    self.today_Lab = lab3;
    self.today_time_Lab = lab4;
    self.yesterday_Lab = lab5;
    self.yesterday_time_Lab = lab6;

    UIButton *bt = [UIButton new];
    [bt setImage:kIMAGEMake(kHMD("icon_retake")) forState:UIControlStateNormal];

    MJWeakSelf
    [bt addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf reloadData];
    }];
    [scriView addSubview:img1];
    [scriView addSubview:img2];
    [scriView addSubview:bt];

    [scriView addSubview:lab1];
    [scriView addSubview:lab2];
    [scriView addSubview:lab3];
    [scriView addSubview:lab4];
    [scriView addSubview:lab5];
    [scriView addSubview:lab6];
    
    CGFloat space = kScaleWidth(12);
    lab1.whc_TopSpace(space).whc_LeftSpace(kScaleWidth(20));
    lab2.whc_TopSpaceToView(0, lab1).whc_LeftSpaceEqualView(lab1);
    
    img1.whc_TopSpaceToView(space, lab2).whc_CenterX(0);
    img2.whc_TopSpaceToView(kMargin16, img1).whc_CenterX(0);
    bt.whc_RightSpaceEqualView(img1).whc_TopSpace(kMargin16);

    lab3.whc_LeftSpaceEqualView(img1).whc_CenterYToView(0, img1).whc_Width(kScaleWidth(150));
    lab4.whc_RightSpaceEqualView(img1).whc_CenterYToView(0, img1).whc_LeftSpaceToView(0, lab3);

    lab5.whc_LeftSpaceEqualView(img2).whc_CenterYToView(0, img2).whc_Width(kScaleWidth(150));
    lab6.whc_RightSpaceEqualView(img2).whc_CenterYToView(0, img2).whc_LeftSpaceToView(0, lab5);

    UILabel *line1 = [UILabel new];
    line1.backgroundColor = kLineAlphaColor(0.5);
    UILabel *line2 = [UILabel new];
    line2.backgroundColor = kLineAlphaColor(0.5);
    [scriView addSubview:line1];
    [scriView addSubview:line2];
    line1.whc_Size(1, 20).whc_CenterYToView(0, img1).whc_RightSpaceEqualView(lab3);
    line2.whc_Size(1, 20).whc_CenterYToView(0, img2).whc_RightSpaceEqualView(lab5);
    
    [self labSetAttrestr:self.today_Lab  :@"今日收益" :@"0"];
    [self labSetAttrestr:self.yesterday_Lab  :@"昨日收益" :@"0"];
    [self labSetAttrestr:self.today_time_Lab  :@"今日开播时长" :@"0分钟"];
    [self labSetAttrestr:self.yesterday_time_Lab  :@"昨日开播时长" :@"0分钟"];
    
    
    UIView *day1 = [UIView new];
    day1.backgroundColor = kWhiteColor;
    day1.layer.cornerRadius = kScaleWidth(12);
    day1.tag = 111888;
    [scriView addSubview:day1];

    UIView *day2 = [UIView new];
    day2.backgroundColor = kWhiteColor;
    day2.layer.cornerRadius = kScaleWidth(12);
    day2.tag = 111889;
    [scriView addSubview:day2];
    
    UILabel *lab9 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    lab9.numberOfLines = 0;
    lab9.text = @"本周\n直播天数";
    [day1 addSubview:lab9];
    UILabel *lab10 = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    lab10.numberOfLines = 0;
    lab10.text = @"本周\n达标天数";
    [day2 addSubview:lab10];

    UILabel *lab11 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab11.tag = 77;
    lab11.textAlignment = NSTextAlignmentCenter;
    [day1 addSubview:lab11];
    UILabel *lab12 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab12.tag = 78;
    lab12.textAlignment = NSTextAlignmentCenter;
    [day2 addSubview:lab12];

    
    
    day1.whc_TopSpaceToView(kMargin16, img2).whc_LeftSpaceEqualView(img1).whc_Width(kScaleWidth(164)).whc_Height(kScaleWidth(70));
    day2.whc_CenterYToView(0, day1).whc_RightSpaceEqualView(img2).whc_SizeEqualView(day1);
    lab9.whc_LeftSpace(kScaleWidth(20)).whc_CenterY(0);
    lab10.whc_LeftSpace(kScaleWidth(20)).whc_CenterY(0);
    lab11.whc_CenterY(0).whc_LeftSpace(kScaleWidth(70)).whc_RightSpace(2);
    lab12.whc_CenterY(0).whc_LeftSpace(kScaleWidth(70)).whc_RightSpace(2);

    
    UIView *botView = [UIView new];
    botView.backgroundColor = kWhiteColor;
    botView.layer.cornerRadius = kScaleWidth(12);
    botView.tag = 888;
    [scriView addSubview:botView];
    
    UILabel *la1 = [UILabel new];
    NSMutableAttributedString *attr1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"收益查询" color:kTitleColor222 font:kGlobelMediumFont(14)];
    [attr1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"（每次仅查看当月数据）" color:kTitleColor999 font:kGlobelRegularFont(10)]];
    la1.attributedText = attr1;
    [botView addSubview:la1];

    UILabel *line = [UILabel new];
    line.backgroundColor = kLineColor;
    [botView addSubview:line];

    UILabel *centLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    [botView addSubview:centLab];

    self.center_time_Lab = centLab;
    
    UIButton *but1 = [UIButton new];
    [but1 setImage:kIMAGEMake(kHMD("icon_pull_left")) forState:UIControlStateNormal];

    [botView addSubview:but1];
    UIButton *but12 = [UIButton new];
    [but12 setImage:kIMAGEMake(kHMD("icon_pull_right")) forState:UIControlStateNormal];

    [botView addSubview:but12];
    

    
    [but1 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf backDateByAdd:false];
    }];
    [but12 addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
        [weakSelf backDateByAdd:true];
    }];
    
    UILabel *alllAB = [UILabel newLabByColor:kTitleColor666 font:kGlobelRegularFont(12)];
    alllAB.text = @"本月总收益";
    [botView addSubview:alllAB];
    
    UIImageView *coinimg = [[UIImageView alloc]initWithImage:kLitCoinImage];

    [botView addSubview:coinimg];
    
    UILabel *montLab = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    montLab.text = @"0";


    self.month_Lab = montLab;
    [botView addSubview:montLab];
    
    la1.whc_TopSpace(kMargin16).whc_LeftSpace(kMargin16);
    line.whc_TopSpace(kScaleWidth(96)).whc_Size(kScaleWidth(265), 1).whc_CenterX(0);
    centLab.whc_CenterX(0).whc_BottomSpaceToView(-kMargin16, line);
    but1.whc_CenterYToView(0, centLab).whc_LeftSpace(kScaleWidth(44));
    but12.whc_CenterYToView(0, centLab).whc_RightSpace(kScaleWidth(44));
    [but1 setEnlargeEdgeWithTop:20 right:20 bottom:20 left:20];
    [but12 setEnlargeEdgeWithTop:20 right:20 bottom:20 left:20];

    alllAB.whc_TopSpaceToView(kScaleWidth(28), line).whc_LeftSpace(kMargin16);
    coinimg.whc_TopSpaceToView(9, alllAB).whc_LeftSpaceEqualView(alllAB);
    montLab.whc_CenterYToView(0, coinimg).whc_LeftSpaceToView(5, coinimg);
    
    UIView *botttView = [UIView new];
    botttView.tag = 8888;
    [botView addSubview:botttView];
    botttView.whc_TopSpaceToView(kMargin16, montLab).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(0);
    
    botView.whc_TopSpaceToView(kMargin16, day1).whc_CenterX(0).whc_Width(kScaleWidth(343)).whc_BottomSpaceEqualViewOffset(botttView, 3);
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        weakSelf.mainScrollView.contentSize = CGSizeMake(kWidth, botView.whc_maxY + 10);
    });
}

- (void)backDateByAdd:(BOOL)add {
    NSCalendar *calender = [NSCalendar currentCalendar];
    NSDateComponents *cmp = [calender components:(NSCalendarUnitMonth | NSCalendarUnitYear) fromDate:self.reqData];
    if (add) {
        [cmp setMonth:[cmp month] + 1];
        if (cmp.month > self.nowMonth.integerValue) {
            return;
        }
    }else{
        [cmp setMonth:[cmp month] - 1];
        if (cmp.month < self.nowMonth.integerValue-2) {
            [Toast showTipsViewWithString:@"暂不支持查询俩月前数据"];
            return;
        }
    }
    NSDate *lastMonDate = [calender dateFromComponents:cmp];
    self.reqData = lastMonDate;
    [self reloadData];
}



- (void)reloadData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = JPSEInstance.qyParm_currentSuspensionId;

    
    NSString *timeSp = [NSString stringWithFormat:kHMD("%ld"), (long)[self.reqData timeIntervalSince1970]];


    self.center_time_Lab.text = [timeSp qyFunc_returnDateFromTimeStampByDateFormat:@"yyyy年MM月"];

    parameters[kHMD("year_month")] = [timeSp qyFunc_returnDateFromTimeStampByDateFormat:kHMD("yyyy-MM-01")];

    
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:qyParm_W_LiveRoomStat pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        YZEVoiceRoomLiveMonthIncomeModel *model = [YZEVoiceRoomLiveMonthIncomeModel yy_modelWithDictionary:responseObject[@"d"]];


        weakSelf.todayModel = model;
        [weakSelf reloadViewData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } showLoading:true];
}

- (void)labSetAttrestr:(UILabel *)lab :(NSString *)topStr :(NSString *)botStr {
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:kstrForMat(topStr, @"\n") color:kWhiteColor font:kGlobelRegularFont(12)];


    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:botStr color:kWhiteColor font:kGlobelMediumFont(16)]];
    att1.yy_lineSpacing = 8;
    att1.yy_alignment = NSTextAlignmentCenter;
    [lab setAttributedText:att1];
}



- (void)reloadViewData {
    self.allLab.text = @(self.todayModel.total_live_dot).stringValue;
    
    [self labSetAttrestr:self.today_Lab  :@"今日收益" :@(self.todayModel.today_live_dot).stringValue];
    [self labSetAttrestr:self.yesterday_Lab  :@"昨日收益" :@(self.todayModel.yesterday_live_dot).stringValue];

    [self labSetAttrestr:self.today_time_Lab  :@"今日开播时长" :[self backTimeLong:self.todayModel.today_live_duration]];
    [self labSetAttrestr:self.yesterday_time_Lab  :@"昨日开播时长" :[self backTimeLong:self.todayModel.yesterday_live_duration]];

    self.month_Lab.text = @(self.todayModel.month_total_dot).stringValue;
    
    
    UILabel *labday1 = [[self.mainScrollView viewWithTag:111888]viewWithTag:77];
    UILabel *labday2 = [[self.mainScrollView viewWithTag:111889]viewWithTag:78];
    labday1.text = kstrForMat(self.todayModel.online_day_number, @"天");
    labday2.text = kstrForMat(self.todayModel.accomplish_day_number, @"天");
    
    UIView *view = [[self.mainScrollView viewWithTag:888]viewWithTag:8888];
    [view removeAllSubviews];
    CGFloat top = 0;
    view.whc_Height(self.todayModel.month_list.count * (20+kMargin16));
    for (YZEMontnListModel *modl in self.todayModel.month_list) {
        UILabel *lab1 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
        lab1.text = [@(modl.date_timestamp).stringValue qyFunc_returnDateFromTimeStampByDateFormat:kHMD("MM-dd")];

        UILabel *lab12 = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(12)];
        lab12.text = [NSString stringWithFormat:@"%.2f%@",modl.dot.floatValue,kCoinName];
        [view addSubview:lab1];
        [view addSubview:lab12];
        lab1.whc_LeftSpace(kMargin16).whc_TopSpace(top);
        lab12.whc_RightSpace(kMargin16).whc_TopSpaceEqualView(lab1);
        top += (20+kMargin16);
    }
    
    MJWeakSelf
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        weakSelf.mainScrollView.contentSize = CGSizeMake(kWidth, [self.mainScrollView viewWithTag:888].whc_maxY + 10);
    });

}



- (NSString *)backTimeLong:(NSInteger)time {
    NSInteger dur =  time;
    NSInteger hour = dur / 3600;
    NSInteger minute = dur / 60  % 60;
    NSString *qyParm_str = kstrForMat(@(minute).stringValue, @"分钟");
    if (hour > 0) {
        qyParm_str = kstrForMat(kstrForMat(@(hour).stringValue, @"小时"), qyParm_str);
    }
    return qyParm_str;
}

@end
