
#import "SWEET_GiftHeadlineVC.h"
#import "WHC_AutoLayout.h"
#import "SWEET_GiftHeadlineCell.h"
#import "SWEETGiftHeadLineModel.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_CustomButton.h"
#import "QYCLA_VoiceRoomTool.h"



@interface SWEET_GiftHeadlineVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource>
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property (nonatomic, weak) UITableView *tableView;

@property(nonatomic, assign) NSInteger page;


@property (nonatomic, weak) UIView *maxHeadView;
@property (nonatomic, weak) UILabel *maxHeadLab;
@property(nonatomic, strong) SWEETGiftHeadLineModel *qyParm_headModel;


@end

@implementation SWEET_GiftHeadlineVC
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message_rich_list");

}
- (BOOL)qyParm_isMax{
    return true;
}
- (void)qyFunc_back {
    [self.navigationController popViewControllerAnimated:true];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    self.page = 1;
    [self setupUI];
    [self getData];
}

- (void)setupUI {
    UIImageView *img = [UIImageView  qyFunc_markImageByName:kHMD("gifthead_bg")];
    UITableView *tab = [UITableView new];
    tab.separatorStyle = UITableViewCellSeparatorStyleNone;
    tab.rowHeight = kScaleWidth(128+8);
    tab.backgroundColor = [UIColor clearColor];
    tab.delegate = self;
    tab.dataSource = self;
    tab.emptyDataSetSource = self;
    [self.view addSubview:tab];
    self.tableView = tab;

    [self.view addSubview:img];

    MJWeakSelf
    tab.mj_header = [QYCLA_YZERefreshGifHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf getData];
    }];;

    tab.mj_footer = [MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page++;
        [weakSelf getListData];
    }];

    UIImageView *imgbg2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("gifthead_icon7"))];

    [self.view addSubview:imgbg2];

    UILabel *lab2232 = [UILabel newLabByColor:kTitleColor222 font:kGlobelMediumFont(16)];
    lab2232.text = @"七日冠军";
    [self.view addSubview:lab2232];
    
    [self.view addSubview:self.wenhaoBtn];

    imgbg2.whc_LeftSpace(kMargin16).whc_TopSpace(8);
    lab2232.whc_LeftSpaceToView(2, imgbg2).whc_CenterYToView(0, imgbg2);

    self.wenhaoBtn.whc_SizeWH(kScaleWidth(15)).whc_RightSpace(kMargin16).whc_CenterYToView(0, imgbg2);

    
    img.whc_Size(kScaleWidth(343), kScaleWidth(158)).whc_TopSpaceToView(10, imgbg2).whc_CenterX(0);
    tab.whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0).whc_TopSpaceToView(42, img);



    UIImageView *imgbg = [[UIImageView alloc]initWithImage:kIMAGEMake(kHMD("gifthead_user_bg"))];
    [self.view addSubview:imgbg];
    imgbg.whc_LeftSpace(kMargin16).whc_TopSpaceToView(0, img);

    UILabel *lab = [UILabel new];
    lab.textColor = kTitleColor222;
    lab.font = kGlobelMediumFont(16);
    lab.text = @"最壕榜";
    [self.view addSubview:lab];
    lab.whc_LeftSpaceToView(2, imgbg).whc_CenterYToView(0, imgbg);
        


        
    UILabel *headLab = [UILabel new];
    headLab.text = @"当前还没有人上榜哦~";
    headLab.font = kGlobelRegularFont(14);
    headLab.textColor = [UIColor whiteColor];
    [self.view addSubview:headLab];
    self.maxHeadLab = headLab;
    UIView *maxView = [UIView new];

    [self.view addSubview:maxView];
    self.maxHeadView = maxView;
    
    maxView.whc_SizeEqualView(img).whc_CenterToView(CGPointZero, img);
    headLab.whc_CenterToView(CGPointZero, maxView);
    maxView.hidden = true;

    
    
    QYCLA_BUserImageView *img1 = [QYCLA_BUserImageView new];
    img1.contentMode = UIViewContentModeScaleAspectFill;

    img1.tag = 1;
    QYCLA_BUserImageView *img2 = [QYCLA_BUserImageView new];
    img2.contentMode = UIViewContentModeScaleAspectFill;

    img2.tag = 2;
    [maxView addSubview:img1];
    [maxView addSubview:img2];
    img1.userInteractionEnabled = true;
    [img1 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf pushUserHome:true];
    }]];
    img2.userInteractionEnabled = true;
    [img2 addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        [weakSelf pushUserHome:false];
    }]];

    
    UIImageView *xin1 = [[UIImageView alloc]initWithImage:kIMAGEMake(kstrForMat(kHMD("giftheadrank_left_xin"), @"2"))];

    [maxView addSubview:xin1];
    UIImageView *xin2 = [[UIImageView alloc]initWithImage:kIMAGEMake(kstrForMat(kHMD("giftheadrank_right_xin"), @"2"))];

    [maxView addSubview:xin2];

    


    
    UIImageView *qyParm_giftImg = [UIImageView new];
    [maxView addSubview:qyParm_giftImg];
    qyParm_giftImg.tag = 3;
    UILabel *lab2 = [UILabel new];
    lab2.font = kGlobelRegularFont(12);
    lab2.textColor = [UIColor whiteColor];
    lab2.textAlignment = NSTextAlignmentCenter;
    [maxView addSubview:lab2];
    lab2.tag = 4;
    
    UIButton *but = [UIButton new];
    but.titleLabel.font = kGlobelRegularFont(12);
    [but setTitleColor:kPinkColor forState:UIControlStateNormal];
    [but setTitle:@"围观" forState:UIControlStateNormal];
    [but setBackgroundImage:[UIImage imageWithQQCorner:^(QQCorner *corner) {
            corner.radius = QQRadiusMake(0, kScaleWidth(12),  kScaleWidth(12),0);
        corner.fillColor = kColor(0xFFE8F3);
    } size:CGSizeMake(kScaleWidth(56), kScaleWidth(23))] forState:UIControlStateNormal];
    [maxView addSubview:but];
    [but addTarget:self action:@selector(pushRoom) forControlEvents:UIControlEventTouchUpInside];

    but.whc_Size(kScaleWidth(56), kScaleWidth(23)).whc_RightSpace(0).whc_TopSpace(kMargin15);

    CGFloat space = kScaleWidth(12);
    qyParm_giftImg.whc_Size(kScaleWidth(60), kScaleWidth(60)).whc_CenterX(0).whc_TopSpace(kScaleWidth(43));
    xin1.whc_RightSpaceToView(space, qyParm_giftImg).whc_CenterYToView(0, qyParm_giftImg);
    xin2.whc_LeftSpaceToView(space, qyParm_giftImg).whc_CenterYToView(0, qyParm_giftImg);

    img1.whc_RightSpaceToView(space, xin1).whc_CenterYToView(0, qyParm_giftImg).whc_Size(kScaleWidth(48), kScaleWidth(48));
    img2.whc_LeftSpaceToView(space, xin2).whc_CenterYToView(0, qyParm_giftImg).whc_SizeEqualView(img1);
    

    lab2.whc_TopSpaceToView(8, qyParm_giftImg).whc_LeftSpace(3).whc_RightSpace(3);

    
    
    kCornerViewBorderRadius(img1, kScaleWidth(24), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(img2, kScaleWidth(24), 0, [UIColor clearColor]);

    
    
    
    
}
- (void)pushUserHome:(BOOL)qyParm_isLeft {
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:qyParm_isLeft?self.qyParm_headModel.send_user_id:self.qyParm_headModel.get_user_id];
}

- (void)lastClick {
    SWEET_GiftHeadlineVC *vc = [SWEET_GiftHeadlineVC new];
    vc.qyParm_isMax = true;
  
    [self.navigationController pushViewController:vc animated:true];
}

- (void)getData {
    [self getListData];
        [self getMaxData];
}
- (void)getMaxData {
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(1);
    parameters[kHMD("pagesize")] = @(1);
    parameters[@"type"] = kHMD("first_max");

    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getGiftTopMsgRanking") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {

        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *rules = [d valueForKey:kHMD("rules")];
        weakSelf.rulesArray = rules;
        NSArray *list = [NSArray yy_modelArrayWithClass:[SWEETGiftHeadLineModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];


        weakSelf.maxHeadView.hidden = list.count == 0;
        weakSelf.maxHeadLab.hidden = list.count != 0;
        if (list.count != 0) {
            [weakSelf setHeadViewModel:list[0]];
        }
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
    } showLoading:NO];
}

- (void)getListData {
    self.tableView.mj_footer.hidden = false;
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"page"] = @(self.page);
    parameters[kHMD("pagesize")] = @(qyParm_MCOListMaxcount);
    parameters[@"type"] = self.qyParm_isMax?kHMD("max"):kHMD("latest");


    MJWeakSelf
    [[RequestManager shareInstance] qyFunc_requestWithPath:kHMD("live/publicchat/getGiftTopMsgRanking") pamameters:parameters qySucHandler:^(id  _Nonnull responseObject) {
        
        NSDictionary *d = [responseObject valueForKey:@"d"];
        NSArray *list = [NSArray yy_modelArrayWithClass:[SWEETGiftHeadLineModel class] json:[[d valueForKey:@"list"] yy_modelToJSONString]];
        if (list.count == 0) {
            weakSelf.tableView.mj_footer.hidden = true;
            return;
        }
        if (list.count < qyParm_MCOListMaxcount) {
            weakSelf.tableView.mj_footer.hidden = true;
        }
        if (weakSelf.page == 1) {
            [weakSelf.dataSourceArray removeAllObjects];
        }
        [weakSelf.dataSourceArray addObjectsFromArray:list];
        [weakSelf.tableView reloadData];
    } otherCodeHandler:^(id  _Nonnull responseObject) {
    } qyFiaHandler:^(NSError * _Nonnull error) {
    } qyParm_endRefresh:^{
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
    } showLoading:NO];
}



- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"SWEET_GiftHeadlineCell";
    SWEET_GiftHeadlineCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[SWEET_GiftHeadlineCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell setDataModel:self.dataSourceArray[indexPath.row]];
    
    cell.qyParm_rankImg.hidden = true;
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    SWEETGiftHeadLineModel *model = self.dataSourceArray[indexPath.row];
    [self pushModel:model];
}

- (void)pushModel:(SWEETGiftHeadLineModel *)model {
    if (model.room_id.isNotBlank && ![model.room_id isEqualToString:@"0"]) {



        [QYCLA_VoiceRoomTool qyFunc_userEnterRoomWithCurrentController:[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] inviteUserId:@"" room_id:model.room_id room_password:@"" qySucHandler:^(id  _Nonnull responseObject) {



        }];
    }else{
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage: model.send_user_id];

    }
}




- (NSMutableArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = @[].mutableCopy;
    }
    return _dataSourceArray;
}
- (NSArray *)rulesArray{
    if (!_rulesArray) {
        _rulesArray = @[];
    }
    return _rulesArray;
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"暂时没有人送礼物哦";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(14);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (void)setHeadViewModel:(SWEETGiftHeadLineModel *)model {
    self.qyParm_headModel = model;
    QYCLA_BUserImageView *view1 = [self.maxHeadView viewWithTag:1];
    view1.contentMode = UIViewContentModeScaleAspectFill;
    [view1 qyFunc_setImageWithUrl:model.send_user_avatar];
    QYCLA_BUserImageView *view2 = [self.maxHeadView viewWithTag:2];
    view2.contentMode = UIViewContentModeScaleAspectFill;
    [view2 qyFunc_setImageWithUrl:model.get_user_avatar];
    
    UIImageView *view3 = [self.maxHeadView viewWithTag:3];
    [view3 qyFunc_setImageWithUrl:model.gift_logo];
    
    NSString *str = [NSString stringWithFormat:@"%@对%@%@，壕刷%@x%@ ",[model.send_user_nickname qyFunc_returnMaxLengthStr:5],[model.get_user_nickname qyFunc_returnMaxLengthStr:5],model.send_gift_text,model.gift_name,model.gift_number];

    UILabel *lab2 = [self.maxHeadView viewWithTag:4];
    lab2.text = str;
}



- (void)pushRoom {
    [self pushModel:self.qyParm_headModel];
}



- (UIView *)listView{
    return self.view;
}


- (UIButton *)wenhaoBtn{
    if (!_wenhaoBtn) {
        UIButton *bt1 = [UIButton new];
        [bt1 setImage:kIMAGEMake(kHMD("wenh_dark")) forState:UIControlStateNormal];

        bt1.hidden = true;
        _wenhaoBtn = bt1;
    }
    return _wenhaoBtn;
}

@end
