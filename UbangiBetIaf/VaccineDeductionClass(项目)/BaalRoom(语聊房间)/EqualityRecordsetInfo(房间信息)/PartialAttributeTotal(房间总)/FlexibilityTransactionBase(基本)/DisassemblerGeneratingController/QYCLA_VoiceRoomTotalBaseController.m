
#import "QYCLA_VoiceRoomTotalBaseController.h"
#import "QYCLA_JPSuspensionEntrance.h"
#import "QYCLA_VoiceRoomTotalHeaderBaseView.h"
#import "QYCLA_VoiceRoomTotalHeaderDetailView.h"
#import "QYCLA_VoiceRoomTotalDetailController.h"
#import "YZEVoiceRoomTotalDateButton.h"
#import "QYCLA_CZHDatePickerView.h"
#import  <BRPickerView.h>

@interface QYCLA_VoiceRoomTotalBaseController ()
@property (nonatomic, weak) QYCLA_VoiceRoomTotalHeaderBaseView *qyParm_headerView;
@property (nonatomic, weak) QYCLA_VoiceRoomTotalHeaderDetailView *qyParm_detailView;

@property (nonatomic, weak) UIButton *roomEarnBtn;
@property (nonatomic, weak) UIButton *giftEarnBtn;
@property (nonatomic, weak) UIButton *gameEarnBtn;

@property (nonatomic, weak) YZEVoiceRoomTotalDateButton *qyParm_startButton;
@property (nonatomic, weak) YZEVoiceRoomTotalDateButton *qyParm_endButton;
@property (nonatomic, weak) UIButton *qyParm_checkButton;


@property (nonatomic, copy) NSString *startDate;
@property (nonatomic, copy) NSString *endDate;

@property (nonatomic, strong) UILabel *gameLab;

@end

@implementation QYCLA_VoiceRoomTotalBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.gk_navTitle = @"房间流水";
    self.view.backgroundColor = kColor(0xffffff);
    self.startDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd"];
    self.endDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd"];
    
    [self qyFunc_setUpView];
    [self qyFunc_getData];
    

}

- (void)qyFunc_setUpView {
    
    UIButton *roomEarnBtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:@"房间流水"];
    [self.view addSubview:roomEarnBtn];
    [roomEarnBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(100), kScaleWidth(30))] forState:UIControlStateSelected];
    [roomEarnBtn setTitleColor:UIColor.whiteColor forState:UIControlStateSelected];
    [roomEarnBtn addTarget:self action:@selector(clickChange:) forControlEvents:UIControlEventTouchUpInside];
    self.roomEarnBtn = roomEarnBtn;
    roomEarnBtn.selected = true;
    
    UIButton *giftEarnBtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:@"收礼流水"];
    [self.view  addSubview:giftEarnBtn];
    [giftEarnBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(100), kScaleWidth(30))] forState:UIControlStateSelected];
    [giftEarnBtn setTitleColor:UIColor.whiteColor forState:UIControlStateSelected];
    [giftEarnBtn addTarget:self action:@selector(clickChange:) forControlEvents:UIControlEventTouchUpInside];
    self.giftEarnBtn = giftEarnBtn;


    UIButton *gameEarnBtn = [UIButton newBtnByPram:kTitleColor222 font:kGlobelRegularFont(14) title:@"套索下单"];
    [self.view  addSubview:gameEarnBtn];
    [gameEarnBtn setBackgroundImage:[UIImage backGradualImageBySize:CGSizeMake(kScaleWidth(100), kScaleWidth(30))] forState:UIControlStateSelected];
    [gameEarnBtn setTitleColor:UIColor.whiteColor forState:UIControlStateSelected];
    [gameEarnBtn addTarget:self action:@selector(clickChange:) forControlEvents:UIControlEventTouchUpInside];
    self.gameEarnBtn = gameEarnBtn;
    
    
    YZEVoiceRoomTotalDateButton *qyParm_startButton = [[YZEVoiceRoomTotalDateButton alloc] init];
    [qyParm_startButton setTitle:@"开始日期" forState:UIControlStateNormal];
    [qyParm_startButton addTarget:self action:@selector(qyFunc_startDate) forControlEvents:UIControlEventTouchUpInside];
    qyParm_startButton.qyParm_dateLabel.text = self.startDate;
    [self.view addSubview:qyParm_startButton];
    self.qyParm_startButton = qyParm_startButton;
    
    self.gameLab = [UILabel newLabByColor:kColor(0x333333) font:kGlobelRegularFont(12)];
    self.gameLab.text = @"";
    [self.view addSubview:self.gameLab];
    
    YZEVoiceRoomTotalDateButton *qyParm_endButton = [[YZEVoiceRoomTotalDateButton alloc] init];
    [qyParm_endButton setTitle:@"结束日期" forState:UIControlStateNormal];
    [qyParm_endButton addTarget:self action:@selector(qyFunc_endDate) forControlEvents:UIControlEventTouchUpInside];
    qyParm_endButton.qyParm_dateLabel.text = self.endDate;
    [self.view addSubview:qyParm_endButton];
    self.qyParm_endButton = qyParm_endButton;
    
    
    UIButton *qyParm_checkButton = [[UIButton alloc] init];
    [qyParm_checkButton setTitle:@"查询" forState:UIControlStateNormal];
    [qyParm_checkButton setTitleColor:kColor(0xffffff) forState:UIControlStateNormal];
    qyParm_checkButton.titleLabel.font = kGlobelMediumFont(14);
    qyParm_checkButton.backgroundColor = kThemeColor;
    [qyParm_checkButton addTarget:self action:@selector(qyFunc_checkDetail) forControlEvents:UIControlEventTouchUpInside];
    [self.view  addSubview:qyParm_checkButton];
    self.qyParm_checkButton = qyParm_checkButton;
    
    
    [self.roomEarnBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(100), kScaleWidth(30)));
        make.left.offset(kScaleWidth(18));
        make.top.equalTo(self.gk_navigationBar.mas_bottom).offset(kScaleWidth(16));
    }];
    [self.giftEarnBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.centerY.mas_equalTo(roomEarnBtn);
        make.left.mas_equalTo(roomEarnBtn.mas_right).offset(kScaleWidth(16));
    }];
    [self.gameEarnBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.centerY.mas_equalTo(roomEarnBtn);
        make.left.mas_equalTo(giftEarnBtn.mas_right).offset(kScaleWidth(16));
    }];
    
 
    
    QYCLA_VoiceRoomTotalHeaderBaseView *qyParm_headerView = [[QYCLA_VoiceRoomTotalHeaderBaseView alloc] init];
    [self.view addSubview:qyParm_headerView];
    self.qyParm_headerView = qyParm_headerView;
    
    QYCLA_VoiceRoomTotalHeaderDetailView *qyParm_detailView = [[QYCLA_VoiceRoomTotalHeaderDetailView alloc] init];
    [self.view addSubview:qyParm_detailView];
    self.qyParm_detailView = qyParm_detailView;
    
    [self.qyParm_headerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.roomEarnBtn.mas_bottom).offset(kScaleWidth(12));
        make.left.right.offset(0);
        make.height.offset(kScaleWidth(94));
    }];
    
    [self.qyParm_detailView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.offset(0);
        make.top.equalTo(self.qyParm_headerView.mas_bottom);
        make.height.offset(kScaleWidth(92));
    }];
    
    CGFloat startButtonW = kWidth - kScaleWidth(38) * 2;
    
    [self.qyParm_startButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(startButtonW, kScaleWidth(43)));
        make.centerX.offset(0);
        make.top.equalTo(qyParm_detailView.mas_bottom).offset(kScaleWidth(68));
    }];
    
    [self.qyParm_endButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(self.qyParm_startButton);
        make.centerX.offset(0);
        make.top.mas_equalTo(self.qyParm_startButton.mas_bottom).offset( kScaleWidth(22));
    }];

    [self.qyParm_checkButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(CGSizeMake(kScaleWidth(150), kScaleWidth(35)));
        make.centerX.offset(0);
        make.top.mas_equalTo(self.qyParm_endButton.mas_bottom).offset( kScaleWidth(80));
    }];
    
    [self.gameLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.qyParm_checkButton.mas_top).offset(-kScaleWidth(12));
        make.centerX.offset(0);
    }];
    
    [self.qyParm_checkButton qyFunc_cornerAllCornersWithCornerRadius:kScaleWidth(35) * 0.5];
    
    self.roomEarnBtn.selected = true;
    self.giftEarnBtn.selected = false;
    self.gameEarnBtn.selected = false;
    
//    if (self.showGameState) {
//        self.gameEarnBtn.hidden = false;
//    }else{
        self.gameEarnBtn.hidden = true;
//    }
    
}

- (void)qyFunc_getData {
    
    
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"room_id"] = JPSEInstance.qyParm_currentSuspensionId;

    
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/room/waterInfo") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [responseObject valueForKey:@"d"];

        NSString *qyParm_total_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"total_coin"]];
       
        NSString *today_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"today_coin"]];
        NSString *yesterday_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"yesterday_coin"]];
         NSString *last_week_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"last_week_coin"]];
        
        
        [self.qyParm_headerView qyFunc_updateDetailWithTotal:qyParm_total_coin];
        
        [self.qyParm_detailView qyFunc_updateToday:today_coin];
        [self.qyParm_detailView qyFunc_updateYesterday:yesterday_coin];
        [self.qyParm_detailView qyFunc_updateLastWeak:last_week_coin];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];
    
    
    NSString *data = [[NSString qyFunc_returnCurrentDateByFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00"];

    parameters [@"hour"] = @"1";
    parameters [@"start_date"] = data;
    parameters [@"end_date"] = data;
    [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/room/waterHour" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *data = [[responseObject valueForKey:@"d"] valueForKey:@"hour"];

        NSString *qyParm_total_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_stat_consume_coin"]];
       
        NSString *today_coin = [NSString stringWithFormat:@"%@", [data valueForKey:@"room_stat_enter_user_count"]];
        [self.qyParm_headerView qyFunc_updateDetailWithHour:qyParm_total_coin people:today_coin];
        
    } qyFiaHandler:^(NSError * _Nonnull error) {
        
    }];

}

- (void)clickChange:(UIButton *)but {

    self.roomEarnBtn.selected = false;
    self.giftEarnBtn.selected = false;
    self.gameEarnBtn.selected = false;
    but.selected = true;
    
    self.qyParm_headerView.hidden = true;
    self.qyParm_detailView.hidden = true;
    
    self.gameLab.text = @"";
    CGFloat headViewHeight = 0;
    CGFloat detailViewHeight = 0;

    if (but == self.roomEarnBtn) {
        self.qyParm_headerView.hidden = false;
        self.qyParm_detailView.hidden = false;
        [self.qyParm_headerView qyFunc_updateShow:false];
        headViewHeight = kScaleWidth(94);
        detailViewHeight = kScaleWidth(92);

        self.startDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd"];
        self.endDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd"];
        self.qyParm_startButton.qyParm_dateLabel.text = self.startDate;
        self.qyParm_endButton.qyParm_dateLabel.text = self.endDate;
        
    }else if (but == self.giftEarnBtn){
        self.qyParm_headerView.hidden = false;
        self.qyParm_detailView.hidden = false;
        [self.qyParm_headerView qyFunc_updateShow:true];
        headViewHeight = kScaleWidth(94);
        detailViewHeight = kScaleWidth(0);
        
        self.startDate = [[NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00:00"];
        self.endDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm:ss"];
        
        self.qyParm_startButton.qyParm_dateLabel.text = [[NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00"];
        self.qyParm_endButton.qyParm_dateLabel.text = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm"];

    }else{
        
        self.gameLab.text = @"请选择时间后点击""查询""";
        headViewHeight = kScaleWidth(0);
        detailViewHeight = kScaleWidth(0);
        
        self.startDate = [[NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00:00"];
        self.endDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm:ss"];
        
        self.qyParm_startButton.qyParm_dateLabel.text = [[NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00"];
        self.qyParm_endButton.qyParm_dateLabel.text = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm"];
    }
 
    [self.qyParm_headerView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.offset(headViewHeight);
    }];
    [self.qyParm_detailView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.height.offset(detailViewHeight);
    }];
    
    

}

- (void)qyFunc_startDate {
    
    // 创建选择器
    BRDatePickerView *strPickerView = [[BRDatePickerView alloc]init];
    if (self.roomEarnBtn.selected) {
        strPickerView.pickerMode = BRDatePickerModeDate;
    }else{
        strPickerView.pickerStyle.columnWidth = kScaleWidth(60);
        strPickerView.pickerMode = BRDatePickerModeYMDH;
    }
    strPickerView.title = @"选择时间";
        
    strPickerView.minDate = [NSDate dateWithTimeIntervalSince1970:QYCLA_UserDefaults.qyFunc_getUserModel.user_create_time.integerValue];
    strPickerView.maxDate = [NSDate date];
    
    strPickerView.pickerStyle.topCornerRadius = kScaleWidth(16);
    strPickerView.pickerStyle.hiddenCancelBtn = YES;
    strPickerView.pickerStyle.titleTextFont = kGlobelMediumFont(16);
    strPickerView.pickerStyle.titleTextColor = kColor(0x333333);
    strPickerView.pickerStyle.doneBtnTitle = @"确定";
    strPickerView.pickerStyle.doneTextFont = kGlobelRegularFont(14);
    strPickerView.pickerStyle.doneTextColor = kColor(0x7B71FF);
    strPickerView.pickerStyle.hiddenTitleLine = YES;
    strPickerView.pickerStyle.separatorColor = [UIColor whiteColor];
    strPickerView.pickerStyle.selectRowTextFont = kGlobelMediumFont(18);
    strPickerView.pickerStyle.pickerTextFont = kGlobelRegularFont(18);
    strPickerView.isAutoSelect = NO;
    strPickerView.resultBlock = ^(NSDate * _Nullable selectDate, NSString * _Nullable selectValue) {
        NSLog(@"selectValue == %@",selectValue);
        NSLog(@"selectDate == %@",selectDate);
        if (self.roomEarnBtn.selected) {
            self.startDate = selectValue;
            self.qyParm_startButton.qyParm_dateLabel.text = self.startDate;
        }else{
            
            self.startDate = [[NSDate br_stringFromDate:selectDate dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00:00"];
            self.qyParm_startButton.qyParm_dateLabel.text = [selectValue stringByAppendingFormat:@":00"];
            
        }
    };
    // 显示
    [strPickerView show];
    
   
}

- (void)qyFunc_endDate {
    
    // 创建选择器
    BRDatePickerView *strPickerView = [[BRDatePickerView alloc]init];
    if (self.roomEarnBtn.selected) {
        strPickerView.pickerMode = BRDatePickerModeDate;
        strPickerView.pickerStyle.hiddenCancelBtn = YES;

    }else{
        strPickerView.pickerStyle.columnWidth = kScaleWidth(60);
        strPickerView.pickerMode = BRDatePickerModeYMDH;
        
        strPickerView.pickerStyle.hiddenCancelBtn = false;
        strPickerView.pickerStyle.cancelBtnTitle = @"至今";
        strPickerView.pickerStyle.cancelTextFont = kGlobelRegularFont(14);
        strPickerView.pickerStyle.cancelTextColor = kColor(0x7B71FF);
        
        strPickerView.cancelBlock = ^{
            self.endDate = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm:ss"];
            self.qyParm_endButton.qyParm_dateLabel.text = [NSDate br_stringFromDate:[NSDate date] dateFormat:@"yyyy-MM-dd HH:mm"];
        };
    }
    strPickerView.title = @"选择时间";
    strPickerView.minDate = [NSDate dateWithTimeIntervalSince1970:QYCLA_UserDefaults.qyFunc_getUserModel.user_create_time.integerValue];
    strPickerView.maxDate = [NSDate date];
    
    strPickerView.pickerStyle.topCornerRadius = kScaleWidth(16);
    strPickerView.pickerStyle.titleTextFont = kGlobelMediumFont(16);
    strPickerView.pickerStyle.titleTextColor = kColor(0x333333);
    strPickerView.pickerStyle.doneBtnTitle = @"确定";
    strPickerView.pickerStyle.doneTextFont = kGlobelRegularFont(14);
    strPickerView.pickerStyle.doneTextColor = kColor(0x7B71FF);
    strPickerView.pickerStyle.hiddenTitleLine = YES;
    strPickerView.pickerStyle.separatorColor = [UIColor whiteColor];
    strPickerView.pickerStyle.selectRowTextFont = kGlobelMediumFont(18);
    strPickerView.pickerStyle.pickerTextFont = kGlobelRegularFont(18);
    strPickerView.isAutoSelect = NO;
    strPickerView.resultBlock = ^(NSDate * _Nullable selectDate, NSString * _Nullable selectValue) {
        NSLog(@"selectValue == %@",selectValue);
        NSLog(@"selectDate == %@",selectDate);
        
        if (self.roomEarnBtn.selected) {
            self.endDate = selectValue;
            self.qyParm_endButton.qyParm_dateLabel.text = self.endDate;
        }else{
            self.endDate = [[NSDate br_stringFromDate:selectDate dateFormat:@"yyyy-MM-dd HH"] stringByAppendingFormat:@":00:00"];
            self.qyParm_endButton.qyParm_dateLabel.text = [selectValue stringByAppendingFormat:@":00"];
        }
    };
    // 显示
    [strPickerView show];
    
}



- (void)qyFunc_checkDetail {
    
    NSInteger star = [NSDate cTimestampFromString:self.startDate format:@"yyyy-MM-dd HH"];
    NSInteger end = [NSDate cTimestampFromString:self.endDate format:@"yyyy-MM-dd HH"];
    if (star > end) {
        [Toast showTipsViewWithString:@"开始日期不能大于结束日期"];
        return;
    }
    
    if (self.gameEarnBtn.selected) {
        
        kWeakSelf
        NSMutableDictionary * parameters = [NSMutableDictionary dictionary];
        parameters[@"room_id"] = JPSEInstance.qyParm_currentSuspensionId;
        parameters[@"start_date"] = self.startDate;
        parameters[@"end_date"] = self.endDate;
        [[RequestManager shareInstance] qyFunc_requestWithPath:@"live/room/cattleWater" pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
            
            NSString *data = [NSString stringWithFormat:@"%@",[[responseObject valueForKey:@"d"] valueForKey:@"sum_cattle_coin"]];
            weakSelf.gameLab.text = [NSString stringWithFormat:@"套索下单：%@ 钻石",data];
        } qyFiaHandler:^(NSError * _Nonnull error) {
            
        } showLoading:true];
    }else{
        QYCLA_VoiceRoomTotalDetailController *qyParm_detail = [[QYCLA_VoiceRoomTotalDetailController alloc] init];
        if(self.giftEarnBtn.selected){
            qyParm_detail.isHour = true;
        }
        qyParm_detail.startDate = self.startDate;
        qyParm_detail.endDate = self.endDate;
        [self.navigationController pushViewController:qyParm_detail animated:YES];
    }
    
}







@end
