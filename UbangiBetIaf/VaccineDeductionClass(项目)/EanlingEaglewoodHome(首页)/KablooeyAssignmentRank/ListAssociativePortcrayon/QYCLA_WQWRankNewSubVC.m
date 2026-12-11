
#import "QYCLA_WQWRankNewSubVC.h"
#import "QYCLA_VoiceRoomTool.h"
#import "QYCLA_RoomRankModel.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_AmplitudeView.h"
#import "UIScrollView+EmptyDataSet.h"

@interface WQWRankNewSubListCell :UITableViewCell

@property(nonatomic, weak) UILabel *qyParm_rankLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;
@property(nonatomic, weak) UILabel *qyParm_userLab;

@property(nonatomic, weak) UIImageView *qyParm_rankImg;
@property(nonatomic, weak) UIImageView *qyParm_sexImg;

@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
- (void)setData:(QYCLA_RoomRankModel *)model;

@end

@implementation WQWRankNewSubListCell
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self == [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self setupView];
    }
    return self;
}

- (void)setupView {
    UILabel *qyParm_rankLab = [UILabel new];
    qyParm_rankLab.textColor = kTitleColor222;
    qyParm_rankLab.font = kGlobelDINABoldFont(18);
    qyParm_rankLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_rankLab = qyParm_rankLab;
    [self addSubview:qyParm_rankLab];

    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;
    [self addSubview:qyParm_userImg];
    qyParm_userImg.layer.masksToBounds = true;
    qyParm_userImg.layer.cornerRadius = kScaleWidth(6);
    self.qyParm_userImg = qyParm_userImg;
    
    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = kTitleColor222;
    qyParm_nameLab.font = kGlobelRegularFont(14);
    self.qyParm_userLab = qyParm_nameLab;
    [self addSubview:qyParm_nameLab];

    UILabel *nameLab2 = [UILabel new];
    nameLab2.textColor = [kTitleColor666 colorWithAlphaComponent:0.5];
    nameLab2.font = kGlobelRegularFont(14);
    self.qyParm_coinLab = nameLab2;
    [self addSubview:nameLab2];
    
    UIImageView *sexImg = [UIImageView new];
    [self addSubview:sexImg];
    self.qyParm_sexImg = sexImg;
    UIImageView *sexIm2 = [UIImageView new];
    [self addSubview:sexIm2];
    self.qyParm_rankImg = sexIm2;
    
    sexIm2.whc_Size(kScaleWidth(35), kScaleWidth(32)).whc_CenterY(0).whc_LeftSpace(10);
    qyParm_rankLab.whc_CenterToView(CGPointZero, sexIm2);
    qyParm_userImg.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpaceToView(4, sexIm2);
    qyParm_nameLab.whc_CenterY(0).whc_LeftSpaceToView(kMargin16, qyParm_userImg);
    sexImg.whc_CenterY(0).whc_LeftSpaceToView(3, qyParm_nameLab);
    nameLab2.whc_RightSpace(kScaleWidth(20)).whc_CenterY(0);

    UIView *inliveView = [UIView new];
    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(1), kScaleWidth(9));
    qyParm_amplitudeView.qyParm_amplitudeColor = kPinkColor;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(3);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(0, kScaleWidth(14));
    [inliveView addSubview:qyParm_amplitudeView];
    [qyParm_amplitudeView qyFunc_showAnimation];
    
    UILabel *kab1 = [UILabel newLabByColor:kPinkColor font:kGlobelRegularFont(10)];
    kab1.text = @"直播中";
    [inliveView addSubview:kab1];
    
    [self addSubview:inliveView];
    inliveView.whc_LeftSpaceToView(3, sexImg).whc_CenterYToView(0, qyParm_nameLab).whc_Height(kScaleWidth(20));
    
    kab1.whc_LeftSpace(kScaleWidth(8)).whc_CenterY(0);
    
    inliveView.tag = 66666;

}


- (void)setData:(QYCLA_RoomRankModel *)model{



        [self.qyParm_rankImg setImage:[UIImage new]];
        [self.qyParm_rankLab setText:model.rank_index];
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_userLab.text = model.user_nickname;
    self.qyParm_coinLab.text = model.total_score;
    [self.qyParm_sexImg setImage:kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender])];
    
    [self viewWithTag:66666].hidden = !(model.room_id.isNotBlank && ![model.room_id isEqualToString:@"0"]);

    
}


@end



@interface QYCLA_WQWRankNewSubVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataArr;

@property(nonatomic, weak) UILabel *qyParm_timeLab;

@property (strong, nonatomic) YYTimer *timer;
@property(nonatomic, assign) NSInteger time;

@property(nonatomic, strong) UIView *headView;
@end

@implementation QYCLA_WQWRankNewSubVC

- (void)viewDidLoad {
    [super viewDidLoad];
    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("live_rank_bgtop")];
    [self.view addSubview:img];
    img.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(350));
    [self setupUI];
    [self getData];

}

- (void)getData {
    
    NSMutableDictionary *dic = [@{@"type":kHMD("this_week")} mutableCopy];


    if (self.isLast) {
        [dic setObject:self.qyParm_index==0?kHMD("last_week"):kHMD("last_month") forKey:@"type"];

    }else{
        [dic setObject:self.qyParm_index==0?kHMD("this_week"):kHMD("this_month") forKey:@"type"];

    }

    
    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:kHMD("room/live/anchorRanking") pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *dic = [responseObject objectForKey:@"d"];



        NSArray *arr = [NSArray yy_modelArrayWithClass:[QYCLA_RoomRankModel class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];


        if ([dic objectForKey:kHMD("end_timestamp")]) {

            NSDate *datenow = [NSDate date];
            NSInteger qyParm_timeStr = [datenow timeIntervalSince1970];
            NSInteger time = [[dic objectForKey:kHMD("end_timestamp")]   intValue] - qyParm_timeStr;

            if (time > 0) {
                weakSelf.time = time;
                [weakSelf timer];
            }else{
                weakSelf.qyParm_timeLab.text = @"";

            }
        }
        if ([dic objectForKey:kHMD("rule_url")]) {

            weakSelf.ruleUrl = [dic objectForKey:kHMD("rule_url")];

        }
        
        [weakSelf.dataArr removeAllObjects];
        [weakSelf.dataArr addObjectsFromArray:arr];
        if (arr.count > 0) {
            [weakSelf setupHeadView:weakSelf.dataArr];
        }
        
        [weakSelf.tableView reloadData];
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}


- (void)setupHeadView:(NSArray *)dataArray {
    
    for (int i = 0; i<3; i++) {
        if (i >= dataArray.count) {
        }else{
            QYCLA_RoomRankModel *model = dataArray[i];
            UIView *vie1 = [self.headView viewWithTag:7777+i];
            QYCLA_BUserImageView *ani = [vie1 viewWithTag:999];
            ani.contentMode = UIViewContentModeScaleAspectFill;

            UILabel *ani2 = [vie1 viewWithTag:9999];
            UILabel *ani3 = [vie1 viewWithTag:99999];
            UIImageView *sexani3 = [vie1 viewWithTag:999999];
            ani2.whc_CenterX(-10);

            [ani qyFunc_setImageWithUrl:model.user_avatar];
            ani2.text = [model.user_nickname qyFunc_returnMaxLengthStr:5];
            ani3.text = model.total_score;
            [sexani3 setImage:kIMAGEMake([model.user_gender qyFunc_returnSexImageNamedWithUserGender])];
            
            [vie1 viewWithTag:66666].hidden = !(model.room_id.isNotBlank && ![model.room_id isEqualToString:@"0"]);


        }
    }

}



- (void)setupUI {
    UIImageView *img = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(12, 12, 0, 0);
        corner.fillColor = kWhiteColor;
    } size:CGSizeMake(kWidth, kScaleWidth(18))]];
    [self.view addSubview:img];
    img.whc_TopSpace(kScaleWidth(245)+kNavigationBarHeight).whc_CenterX(0);

    [self headView];
    UILabel *lab = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.5] font:kGlobelMediumFont(12)];
    [self.view addSubview:lab];
    lab.text = @"榜单结束倒计时";
    self.qyParm_timeLab = lab;
    lab.whc_LeftSpace(kMargin16).whc_TopSpaceEqualViewOffset(self.headView, 16);


    [self.view addSubview:self.tableView];
    self.tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(-5, img);
}

- (void)jumpVC:(QYCLA_RoomRankModel *)model{
    if (model.room_id.isNotBlank && ![model.room_id isEqualToString:@"0"]) {

        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id: model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {

        }];
    }else{
        if (model.user_id != 0) {
            [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];
        }
    }
}



- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {

    WQWRankNewSubListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WQWRankSubListCell")];


    cell.backgroundColor = [UIColor clearColor];
    [cell setData:self.dataArr[indexPath.row+3]];

    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return MAX(self.dataArr.count-3,0);
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self jumpVC:self.dataArr[indexPath.row+3]];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(72);
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] init];
        tableView.delegate = self;
        tableView.dataSource = self;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.showsVerticalScrollIndicator = false;
        [tableView registerClass:[WQWRankNewSubListCell class] forCellReuseIdentifier:kHMD("WQWRankSubListCell")];
        tableView.emptyDataSetSource = self;
        _tableView = tableView;
    }
    return _tableView;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    return [QYCLA_YZEGlobalTool qyFunc_markString:@"赶紧给喜欢的主播送礼助TA上榜吧" color:kTitleColor999 font:kGlobelRegularFont(12)];
}
- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView{
    return kListNullImage;;
}

- (NSMutableArray *)dataArr {
    if (!_dataArr) {
        _dataArr = @[].mutableCopy;
    }
    return _dataArr;
}

- (UIView *)headView{
    if (!_headView) {
        UIView *view = [UIView new];
        _headView = view;
        [self.view addSubview:view];
        view.whc_CenterX(0).whc_TopSpace(kNavigationBarHeight).whc_Width(kWidth).whc_Height(kScaleWidth(245));
        
        for (int i = 0;i <3; i++) {
            UIView *vie1 = [self backTopheadView:i];
            vie1.tag = i+7777;
            [view addSubview:vie1];
            
            vie1.whc_Size(kScaleWidth(kWidth/3), kScaleWidth(220));
            
            vie1.whc_TopSpace(kScaleWidth(i == 0?0:20));
            if (i==0) {
                vie1.whc_CenterX(0);
            }else if(i == 1){
                vie1.whc_LeftSpace(0);
            }else{
                vie1.whc_RightSpace(0);
            }
        }
        
    }
    return _headView;
}

- (void)touchTopUser:(UIButton *)sender {
    NSInteger i = sender.superview.tag-7777;
    if (i >= self.dataArr.count) {
    }else{
        QYCLA_RoomRankModel *model = self.dataArr[i];
        [self jumpVC:model];
    }
}

- (UIView *)backTopheadView:(NSInteger)index {
    UIView *view = [UIView new];
    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];

    [view addSubview:qyParm_userImg];
    qyParm_userImg.userInteractionEnabled = true;
    qyParm_userImg.tag = 999;
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFit;
    [qyParm_userImg setImage:kUserImage];



    UIImageView *img = [UIImageView qyFunc_markImageByName:kstrForMat(kHMD("live_rank_n"), @(index+1).stringValue)];

    [view addSubview:img];
    
    UILabel *lab = [UILabel newLabByColor:kWhiteColor font:kGlobelMediumFont(14)];
    [view addSubview:lab];
    lab.text = @"虚位以待";
    
    UIImageView *sexImg = [UIImageView new];
    [view addSubview:sexImg];

    
    UILabel *lab2 = [UILabel newLabByColor:[kWhiteColor colorWithAlphaComponent:0.5] font:kGlobelRegularFont(14)];
    [view addSubview:lab2];
    lab.tag = 9999;
    lab2.tag = 99999;
    sexImg.tag = 999999;

    
    UIButton *but = [UIButton new];
    [view addSubview:but];
    but.whc_SizeEqualView(qyParm_userImg).whc_CenterToView(CGPointZero, qyParm_userImg);
    
    [but addTarget:self action:@selector(touchTopUser:) forControlEvents:UIControlEventTouchUpInside];

    
    CGFloat wheight = kScaleWidth(60);
    CGFloat bwheight = kScaleWidth(24);
    if (index == 0) {
        wheight = kScaleWidth(80);
        bwheight = kScaleWidth(26);

        kCornerViewBorderRadius(qyParm_userImg, kScaleWidth(15), 2, kWhiteColor);
    }else{
        
        kCornerViewBorderRadius(qyParm_userImg, kScaleWidth(10), 2, kWhiteColor);
    }
    
    NSArray *imageNameArr = @[kHMD("rank_head_one"),kHMD("rank_head_two"),kHMD("rank_head_three")];
    UIImageView *img0 = [UIImageView qyFunc_markImageByName:imageNameArr[index]];
    
    [view addSubview:img0];
    img0.whc_SizeWH(kScaleWidth(21)).whc_TopSpaceEqualViewOffset(qyParm_userImg, -kScaleWidth(10)).whc_LeftSpaceEqualViewOffset(qyParm_userImg, -kScaleWidth(10));
    
    qyParm_userImg.whc_Center(0, 0).whc_SizeWH(wheight);
    
    img.whc_SizeWH(bwheight).whc_CenterX(0).whc_BottomSpaceEqualViewOffset(qyParm_userImg, -bwheight/2);

    lab.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(15), img);
    sexImg.whc_CenterYToView(0, lab).whc_LeftSpaceToView(3, lab);
    lab2.whc_CenterX(0).whc_TopSpaceToView(5, lab);
    
    
    UIView *inliveView = [UIView new];
    
    QYCLA_AmplitudeView *qyParm_amplitudeView = [[QYCLA_AmplitudeView alloc] init];
    qyParm_amplitudeView.mj_x = 5;
    qyParm_amplitudeView.qyParm_amplitudeSize = CGSizeMake(kScaleWidth(1), kScaleWidth(9));
    qyParm_amplitudeView.qyParm_amplitudeColor = kPinkColor;
    qyParm_amplitudeView.qyParm_amplitudeInstanceWidth = kScaleWidth(3);
    qyParm_amplitudeView.qyParm_amplitudePosition = CGPointMake(0, kScaleWidth(12));
    [inliveView addSubview:qyParm_amplitudeView];

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [qyParm_amplitudeView qyFunc_showAnimation];
    });
    
    UILabel *kab1 = [UILabel newLabByColor:kPinkColor font:kGlobelMediumFont(10)];
    kab1.text = @"直播中";
    [inliveView addSubview:kab1];
    
    [view addSubview:inliveView];
    
    kab1.whc_LeftSpace(kScaleWidth(8)+5).whc_CenterY(0);

    inliveView.layer.cornerRadius = 8;
    inliveView.backgroundColor = kWhiteColor;
    inliveView.tag = 66666;
    inliveView.hidden = true;
    inliveView.whc_Size(kScaleWidth(45), 16).whc_CenterX(0).whc_BottomSpaceEqualView(qyParm_userImg);
    

    return view;
}

- (UIView *)listView{
    return self.view;
}


- (void)dealloc{
    [_timer invalidate];
    _timer = nil;
}

- (YYTimer *)timer {
    if (!_timer) {
        _timer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(countdownAction) repeats:true];
    }
    return _timer;
}
- (void)countdownAction {
    NSString *str = @"";


    if (self.time > 0) {
        if (self.time < 60) {
            str = [NSString stringWithFormat:@"0天0时0分%02zd秒", self.time];
        } else if(self.time >= 60 && self.time < 3600){
            str = [NSString stringWithFormat:@"0天0时%02zd分%02zd秒", self.time/60, self.time%60];
        }else if (self.time >= 3600 && self.time < 3600*24){
            str = [NSString stringWithFormat:@"0天%02zd时%02zd分%02zd秒", self.time/3600,self.time%3600/60, self.time%60];
        }else{
            str = [NSString stringWithFormat:@"%02zd天%02zd时%02zd分%02zd秒", self.time/3600/24,self.time/3600%24,self.time%3600/60, self.time%60];
        }
    }else{
        [self.timer invalidate];
        self.timer = nil;
        [self getData];
    }
    self.time --;
    self.qyParm_timeLab.text = kstrForMat(@"榜单结束倒计时：",str);
}

@end
