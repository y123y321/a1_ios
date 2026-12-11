
#import "QYCLA_WQWRankSubVC.h"
#import "QYCLA_GradientView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_RoomRankModel.h"
#import "QYCLA_HeatRankModel.h"
#import "QYCLA_CustomButton.h"

#import "QYCLA_YZESkillSharingEmptyCell.h"
#import "QYCLA_VoiceRoomTool.h"

@interface WQWRankSubListCell :UITableViewCell
@property(nonatomic, weak) UILabel *qyParm_rankLab;
@property(nonatomic, weak) UILabel *qyParm_coinLab;
@property(nonatomic, weak) UILabel *qyParm_userLab;

@property(nonatomic, weak) QYCLA_BUserImageView *qyParm_userImg;
@property(nonatomic, weak) UIButton *qyParm_liveBtn;

- (void)setData:(QYCLA_RoomRankModel *)model;
-(void)setData2:(XZHeatRoomInfo *)model;
@end

@implementation WQWRankSubListCell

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
    qyParm_rankLab.font = [UIFont fontWithName:kHMD("Impact") size:kScaleWidth(18)];


    qyParm_rankLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_rankLab = qyParm_rankLab;
    [self addSubview:qyParm_rankLab];

    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self addSubview:qyParm_userImg];
    qyParm_userImg.layer.masksToBounds = true;
    qyParm_userImg.layer.cornerRadius = kScaleWidth(24);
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


    
    UIButton *but = [UIButton new];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitleColor:kThemeColor forState:UIControlStateNormal];
    [self addSubview:but];
    but.userInteractionEnabled = false;
    self.qyParm_liveBtn = but;
    kCornerViewBorderRadius(but, kScaleWidth(12.5), 1, kThemeColor);
    
    qyParm_userImg.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kScaleWidth(56));
    qyParm_rankLab.whc_LeftSpace(0).whc_CenterY(0).whc_RightSpaceToView(0, qyParm_userImg);
    but.whc_RightSpace(kScaleWidth(24)).whc_CenterY(0).whc_Size(kScaleWidth(60), kScaleWidth(25));
    qyParm_nameLab.whc_TopSpaceEqualView(qyParm_userImg).whc_LeftSpaceToView(kMargin16, qyParm_userImg).whc_RightSpaceToView(10, but);
    nameLab2.whc_BottomSpaceEqualView(qyParm_userImg).whc_LeftSpaceEqualView(qyParm_nameLab).whc_RightSpaceEqualView(qyParm_nameLab);
}


- (void)setData:(QYCLA_RoomRankModel *)model{
    self.qyParm_liveBtn.hidden = false;
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_userLab.text = model.user_nickname;
    self.qyParm_coinLab.text = model.total_score;
    [self.qyParm_liveBtn setTitle:[model.user_live_flg isEqualToString:@"Y"]?@"直播中":@"未开播" forState:UIControlStateNormal];
}
- (void)setData2:(XZHeatRoomInfo *)model{
    self.qyParm_liveBtn.hidden = false;
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.room_cover];
    self.qyParm_userLab.text = model.room_name;
    self.qyParm_coinLab.text = model.room_hot_rank_total_value != nil?model.room_hot_rank_total_value:model.party_price;
    
    if(model.last_party_price){
        if([model.last_party_price integerValue] - [model.party_price integerValue] >= 0){
            self.qyParm_coinLab.text = [NSString stringWithFormat:@"距前1名%ld", [model.last_party_price integerValue] - [model.party_price integerValue]];
        }
    }
    
    [self.qyParm_liveBtn setTitle:@"进房" forState:UIControlStateNormal];
}

@end



@implementation WQWRankSubHeadView

- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupUI];
        [self refreshUI];
    }
    return self;
}
- (void)setData3:(WQWRoomPKRankModel *)model{
    self.model = model;
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.room_cover];
    self.qyParm_userLab.text = model.room_name;
    self.qyParm_coinLab.text = model.score;
    self.qyParm_inpkImg.hidden = ![model.in_pk_flg isEqualToString:@"Y"];


}

- (void)setData:(QYCLA_RoomRankModel *)model{
    self.model = model;
    self.qyParm_liveBtn.hidden = false;
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.user_avatar];
    self.qyParm_userLab.text = model.user_nickname;
    self.qyParm_coinLab.text = model.total_score;
    [self.qyParm_liveBtn setTitle:[model.user_live_flg isEqualToString:@"Y"]?@"直播中":@"未开播" forState:UIControlStateNormal];

}
- (void)setData2:(XZHeatRoomInfo *)model{
    self.model = model;
    self.qyParm_liveBtn.hidden = false;
    [self.qyParm_userImg qyFunc_setImageWithUrl:model.room_cover];
    self.qyParm_userLab.text = model.room_name;
    self.qyParm_coinLab.text = model.room_hot_rank_total_value != nil?model.room_hot_rank_total_value:model.party_price;
    
    if(model.last_party_price){
        if(model.rank_index && [model.rank_index integerValue] == 0){
            self.qyParm_coinLab.text = @"";
        }else{
            if([model.last_party_price integerValue] - [model.party_price integerValue] >= 0){
                self.qyParm_coinLab.text = [NSString stringWithFormat:@"距前1名%ld", [model.last_party_price integerValue] - [model.party_price integerValue]];
            }
        }
    }
    [self.qyParm_liveBtn setTitle:@"进房" forState:UIControlStateNormal];
}
- (void)refreshUI {
    self.qyParm_userImg.image = kPlaceUserImage;

    self.qyParm_userLab.text = @"虚位以待";
    self.qyParm_coinLab.text = @"—";




}
- (void)setTag:(NSInteger)tag{
    [super setTag:tag];
    switch (tag) {
        case 0:
            self.qyParm_userImg.whc_SizeWH(kScaleWidth(80));
            self.qyParm_bgImg.image = kIMAGEMake(kHMD("live_rank_n0"));
            kCornerViewBorderRadius(self.qyParm_userImg, kScaleWidth(40), 2, kWhiteColor);
            break;
        case 1:
//            self.qyParm_bgImg.image = kIMAGEMake(kHMD("rank_head_two"));

            break;
        case 2:
//            self.qyParm_bgImg.image = kIMAGEMake(kHMD("rank_head_three"));

            break;
        default:
            break;
    }
}
- (void)setupUI {
    UIImageView *qyParm_img = [[UIImageView alloc]init];
    self.qyParm_bgImg = qyParm_img;

    QYCLA_BUserImageView *qyParm_userImg = [[QYCLA_BUserImageView alloc] init];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;

    [self addSubview:qyParm_userImg];
    qyParm_userImg.contentMode = UIViewContentModeScaleAspectFill;
    kCornerViewBorderRadius(qyParm_userImg, kScaleWidth(30), 2, kWhiteColor);
    self.qyParm_userImg = qyParm_userImg;
    [self addSubview:qyParm_img];

    UILabel *qyParm_nameLab = [UILabel new];
    qyParm_nameLab.textColor = [UIColor whiteColor];
    qyParm_nameLab.font = kGlobelMediumFont(14);
    qyParm_nameLab.textAlignment = NSTextAlignmentCenter;
    self.qyParm_userLab = qyParm_nameLab;
    [self addSubview:qyParm_nameLab];
    
    
    UILabel *nameLab2 = [UILabel new];
    nameLab2.textColor = [[UIColor whiteColor] colorWithAlphaComponent:0.5];
    nameLab2.font = kGlobelRegularFont(14);
    nameLab2.textAlignment = NSTextAlignmentCenter;
    self.qyParm_coinLab = nameLab2;
    [self addSubview:nameLab2];

    UIButton *but = [UIButton new];
    [but setBackgroundColor:[UIColor whiteColor]];
    [but.titleLabel setFont:kGlobelRegularFont(12)];
    [but setTitleColor:kThemeColor forState:UIControlStateNormal];
    but.layer.cornerRadius = kScaleWidth(12.5);
    but.userInteractionEnabled = false;
    [self addSubview:but];
    self.qyParm_liveBtn = but;
    
    
    SDAnimatedImageView *imgpk = [[SDAnimatedImageView alloc]initWithImage:[SDAnimatedImage imageNamed:[kHMD("host_pkAnation")qyFunc_AppendGif]]];
    imgpk.hidden = true;
    [self addSubview:imgpk];
    self.qyParm_inpkImg = imgpk;
    imgpk.whc_CenterYToView(0, qyParm_nameLab).whc_LeftSpaceToView(5, qyParm_nameLab).whc_Size(20, 20);

    
    qyParm_userImg.whc_CenterX(0).whc_TopSpace(kScaleWidth(30)).whc_Size(kScaleWidth(60), kScaleWidth(60));
    qyParm_img.whc_SizeWH(kScaleWidth(30)).whc_TopSpaceEqualViewOffset(qyParm_userImg, -kScaleWidth(16)).whc_RightSpaceEqualViewOffset(qyParm_userImg, -2);

    qyParm_nameLab.whc_TopSpaceToView(kScaleWidth(20), qyParm_userImg).whc_CenterX(0).whc_WidthAuto().whc_Width(kScaleWidth(85)).whc_LessOrEqual();
    nameLab2.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpaceToView(kScaleWidth(4), qyParm_nameLab);
    but.whc_CenterX(0).whc_TopSpaceToView(kScaleWidth(10), nameLab2).whc_Size(kScaleWidth(60), kScaleWidth(25));
    self.qyParm_liveBtn.hidden = true;

}

@end


@interface QYCLA_WQWRankSubVC ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataArr;

@property (nonatomic, strong) NSMutableArray *qyParm_headViewArr;
@property (nonatomic, weak) UIView *qyParm_headView;

@property(nonatomic, weak) UIView *qyParm_timeView;
@property(nonatomic, weak) UILabel *qyParm_timeLab;



@property (strong, nonatomic) YYTimer *timer;
@property(nonatomic, assign) NSInteger time;
@end

@implementation QYCLA_WQWRankSubVC


- (void)viewDidLoad {
    [super viewDidLoad];

    self.gk_navTitleColor = kWhiteColor;
    self.gk_navBackgroundColor = [UIColor clearColor];
    self.gk_navTitle = self.qyParm_index == 0? @"派对小时榜（往期）": @"派对热度榜（往期）";
    self.gk_backStyle = GKNavigationBarBackStyleWhite;

    [self setupUI];
    
    [self getData];

    if (!self.qyParm_isLive) {
        self.qyParm_timeView.hidden = false;
        self.qyParm_timeView.whc_Height(kScaleWidth(40));
        if (self.qyParm_isLast) {
            [self.qyParm_timeView viewWithTag:88].hidden = true;
//            NSString *str = [NSString qyFunc_returnCurrentDateHHMM];
//            NSArray *timeAr = [str componentsSeparatedByString:@":"];


            self.qyParm_timeLab.text = @"";//[NSString stringWithFormat:@"上一小时：%@:00-%@:00",timeAr[0],@([timeAr[0]intValue]+1).stringValue];

        }
    }else{
        self.gk_navBackgroundColor = [UIColor clearColor];

    }
  
}


- (void)countdownAction {
    NSString *str = @"";


    if (self.time > 0) {
        if (self.time < 60) {
            str = [NSString stringWithFormat:kHMD("00:%02zd"), self.time];

        } else if(self.time >= 60 && self.time < 3600){
            str = [NSString stringWithFormat:kHMD("%02zd:%02zd"), self.time/60, self.time%60];

        }
    }else{
        [self.timer invalidate];
        self.timer = nil;
        [self getData];
    }
    self.time --;
    self.qyParm_timeLab.text = kstrForMat(@"距离榜单结束：",str);
}

- (YYTimer *)timer {
    if (!_timer) {
        _timer = [YYTimer timerWithTimeInterval:1 target:self selector:@selector(countdownAction) repeats:true];
    }
    return _timer;
}
- (void)dealloc{
    [self.timer invalidate];
    self.timer = nil;
}

- (void)lastClick {
    QYCLA_WQWRankSubVC *vc = [QYCLA_WQWRankSubVC new];
    vc.qyParm_isLast = true;
    vc.qyParm_index = self.qyParm_index;
 
    [self.navigationController pushViewController:vc animated:true];
}

- (void)getData {
    
    NSMutableDictionary *dic = [@{@"type":self.qyParm_index==0?kHMD("daily_list"):kHMD("weekly_list")} mutableCopy];

    
    
    NSString *url = kHMD("room/live/anchorRanking");


    if (!self.qyParm_isLive) {
        [dic setObject:kHMD("daily_list") forKey:@"type"];

        if (self.qyParm_index == 1)
            [dic setObject:@"-1" forKey:@"room_id"];



        url = self.qyParm_index == 0 ? kHMD("live/rank/PartyRankingList"):kHMD("live/rank/roomHot");

        if (self.qyParm_isLast) {
            if (self.qyParm_index == 1) {
                url = kHMD("live/rank/lastHourRoomHotRank");

            }else{
                [dic setObject:@"1" forKey:kHMD("last_hour")];



            }
        }
    }else{
        [dic setObject:self.qyParm_index==0?kHMD("this_week"):kHMD("this_month") forKey:@"type"];

    }

    MJWeakSelf
    [[RequestManager shareInstance]qyFunc_requestWithPath:url pamameters:dic qySucHandler:^(id  _Nonnull responseObject) {
        NSDictionary *dic = [responseObject objectForKey:@"d"];



        NSArray *arr = @[];
        if (!weakSelf.qyParm_isLive) {
            if (self.qyParm_index == 0) {
                arr = [NSArray yy_modelArrayWithClass:[XZHeatRoomInfo class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];


            }else{
                arr = [NSArray yy_modelArrayWithClass:[XZHeatRoomInfo class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];


                if (!weakSelf.qyParm_isLast)
                    weakSelf.qyParm_timeLab.text = kstrForMat(@"当前时间段：", [dic objectForKey:@"rank_time"]);
            }
        }else{
            arr = [NSArray yy_modelArrayWithClass:[QYCLA_RoomRankModel class] json:[[dic objectForKey:@"list"]yy_modelToJSONString]];

            if ([dic objectForKey:kHMD("rule_url")]) {

                weakSelf.ruleUrl = [dic objectForKey:kHMD("rule_url")];

            }
        }
        if (!weakSelf.qyParm_isLive&& weakSelf.qyParm_index == 0 && !weakSelf.qyParm_isLast) {
            NSDate *datenow = [NSDate date];
            NSInteger qyParm_timeStr = [datenow timeIntervalSince1970];
            NSInteger time = [[responseObject objectForKey:@"t"] intValue];


            ;
            NSString *str = [@(time).stringValue qyFunc_returnDateFromTimeStampByDateFormat:@"HH:mm"];

            NSArray *timeAr = [str componentsSeparatedByString:@":"];

            self.qyParm_timeLab.text = @"";//[NSString stringWithFormat:@"当前小时：%@:00-%@:00",timeAr[0],@([timeAr[0]intValue]+1).stringValue];
        }
        
        if (arr.count > 0) {
            
            if (!weakSelf.qyParm_isLive) {
                if (self.qyParm_index == 0) {
                    NSString *last_party_price = @"0";
                    
                    for (NSInteger i = 0; i < arr.count; i++) {
                        XZHeatRoomInfo *rank = arr[i];
                        rank.rank_index = [NSString stringWithFormat:@"%ld",i];
                        rank.last_party_price = last_party_price;
                        last_party_price = rank.party_price;
                    }
                }
            }
            
            [weakSelf.dataArr removeAllObjects];
            for (int i = 0; i < MIN(3, arr.count); i++) {
                WQWRankSubHeadView *view = weakSelf.qyParm_headViewArr[i];
                if (!weakSelf.qyParm_isLive) {
                    if (self.qyParm_index == 0) {
                        [view setData2:arr[i]];
                    }else
                        [view setData2:arr[i]];
                }else{
                        [view setData:arr[i]];
                }
            }
            if (arr.count > 3) {
                for (int i =3; i<arr.count; i++) {
                    [weakSelf.dataArr addObject:arr[i]];
                }
            }
            [weakSelf.tableView reloadData];
            weakSelf.qyParm_headView.hidden = false;
        }
    } qyFiaHandler:^(NSError * _Nonnull error) {
    }];
}

- (void)setupUI {
    


     
    UIImageView *img = [UIImageView qyFunc_markImageByName:kHMD("live_rank_bgtop")];

    [self.view addSubview:img];
    img.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(350));

    
    UIImageView *img2 = [[UIImageView alloc]initWithImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
        corner.radius = QQRadiusMake(12, 12, 0, 0);
        corner.fillColor = kWhiteColor;
    } size:CGSizeMake(kWidth, kScaleWidth(18))]];
    [self.view addSubview:img2];
    img2.whc_TopSpace(kScaleWidth(245)+kNavigationBarHeight).whc_CenterX(0);

    
    UIView *qyParm_headView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(250))];

    
    CGFloat w = ceil( kScaleWidth(347) / 3);
    CGFloat h = kScaleWidth(230);
    WQWRankSubHeadView *view1 = [WQWRankSubHeadView new];
    WQWRankSubHeadView *view2 = [WQWRankSubHeadView new];
    WQWRankSubHeadView *view3 = [WQWRankSubHeadView new];
    [qyParm_headView addSubview:view1];
    [qyParm_headView addSubview:view2];
    [qyParm_headView addSubview:view3];
    self.qyParm_headViewArr = [@[view1,view2,view3]mutableCopy];
    for (NSInteger i = 0; i<self.qyParm_headViewArr.count; i++) {
        WQWRankSubHeadView *view = self.qyParm_headViewArr[i];
        view.tag = i;
        view.userInteractionEnabled = true;
        [view addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
            [self qyParm_clickUser:i];
        }]];
    }

    view1.whc_CenterX(0).whc_TopSpace(kScaleWidth(5)).whc_Size(w, h);
    view2.whc_CenterX(-w).whc_TopSpace(kScaleWidth(30)).whc_Size(w, h);
    view3.whc_CenterX(w).whc_TopSpace(kScaleWidth(30)).whc_Size(w, h);
    
    [self.view addSubview:qyParm_headView];
    
    
    UIView *qyParm_timeView = [UIView new];
    [self.view addSubview:qyParm_timeView];
    qyParm_timeView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kNavigationBarHeight + 15).whc_Height(0);
    qyParm_timeView.hidden = true;
    self.qyParm_timeView = qyParm_timeView;

    UILabel *lab = [UILabel new];
    lab.font = kGlobelRegularFont(12);
    lab.textColor = [UIColor whiteColor];
    lab.text = @"距离榜单结束：";
    [qyParm_timeView addSubview:lab];
    self.qyParm_timeLab = lab;
    lab.whc_LeftSpace(kMargin16).whc_CenterY(0);
    
    
    qyParm_headView.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kNavigationBarHeight).whc_Height(kScaleWidth(245));
    self.qyParm_headView = qyParm_headView;
    [self.view addSubview:self.tableView];
    self.tableView.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(-5, img2);
}
- (void)jumpVC:(QYCLA_RoomRankModel *)model{
    if (self.qyParm_isLive) {
        if ([model.user_live_flg isEqualToString:@"Y"]) {



            [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id: model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




            }];
        }else{
            if (model.user_id != 0) {
                [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.user_id];

            }
        }
    }else{
        [QYCLA_BuriedPointTool insertPointRoomType:PointRoomRankListEnter];
        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id: model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {




        }];
    }
}
- (void)qyParm_clickUser:(NSInteger)index {
    if (index > 2) {
        QYCLA_RoomRankModel *model = self.dataArr[index-3];
        [self jumpVC:model];
    }else{
        WQWRankSubHeadView *view = self.qyParm_headViewArr[index];
        [self jumpVC:view.model];
    }
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    if (self.dataArr.count == 0) {
        NSString *text = @"数据统计中~\n赶紧给喜欢的派对送礼助TA上榜吧";
        QYCLA_YZESkillSharingEmptyCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];


        [cell.qyParm_emptyLab setText:text];
        cell.backgroundColor = [UIColor clearColor];
        return cell;
    }

    WQWRankSubListCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("WQWRankSubListCell")];


    cell.backgroundColor = [UIColor clearColor];
    [cell.qyParm_rankLab setText:@(indexPath.row+4).stringValue];
    if (!self.qyParm_isLive) {
        if (self.qyParm_index == 0) {
            [cell setData2:self.dataArr[indexPath.row]];
        }else
        [cell setData2:self.dataArr[indexPath.row]];
    }else{
        [cell setData:self.dataArr[indexPath.row]];
    }
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count?:1;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [self qyParm_clickUser:indexPath.row+3];
}
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (self.dataArr.count == 0) {
        return 200;
    }
    return kScaleWidth(68);
}

- (UITableView *)tableView {
    if (!_tableView) {
        UITableView *tableView = [[UITableView alloc] init];
        tableView.delegate = self;
        tableView.dataSource = self;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.backgroundColor = [UIColor whiteColor];
        tableView.showsVerticalScrollIndicator = false;
        [tableView registerClass:[WQWRankSubListCell class] forCellReuseIdentifier:kHMD("WQWRankSubListCell")];


        [tableView registerNib:[UINib nibWithNibName:resid bundle:nil] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_YZESkillSharingEmptyCell")];



        _tableView = tableView;
    }
    return _tableView;
}

- (NSMutableArray *)dataArr {
    if (!_dataArr) {
        _dataArr = @[].mutableCopy;
    }
    return _dataArr;
}



- (UIView *)listView{
    return self.view;
}


- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
 
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
 
}
@end
