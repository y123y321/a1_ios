
#import "QYCLA_TitleOfNobilityRankSubVC.h"
#import "JXPagerView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_CHRankSubCell.h"

@interface QYCLA_TitleOfNobilityRankHeadView : UIView
@property(nonatomic, copy) NSString *userId;

- (instancetype)initWithIndex:(NSInteger)index;


@property(nonatomic, strong) UILabel *userLab;
@property(nonatomic, strong) UILabel *loveLab;
@property(nonatomic, strong) QYCLA_BUserImageView *user_img;

@end

@implementation QYCLA_TitleOfNobilityRankHeadView

- (instancetype)initWithIndex:(NSInteger)index{
    self = [super init];
    if (self) {
        [self setupUI:index];
        self.userInteractionEnabled = true;
        [self addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(touchUser)]];
    }
    return self;
}

- (void)touchUser {
    if (self.userId.isNotBlank) {
        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:self.userId];
    }
}

- (void)setupUI:(NSInteger)index {
    NSArray *imgNameArr = @[kHMD("chrank_ph1"),kHMD("chrank_ph2"),kHMD("chrank_ph3")];

    NSArray *imgNameArr2 = @[kHMD("chrank_ph11"),kHMD("chrank_ph22"),kHMD("chrank_ph33")];


    UIImageView *img = [UIImageView qyFunc_markImageByName:imgNameArr[index]];
    
    QYCLA_BUserImageView *userImg = [[QYCLA_BUserImageView alloc]initWithImage:kIMAGEMake(imgNameArr2[index])];
    userImg.contentMode = UIViewContentModeScaleAspectFill;

    self.user_img = userImg;
    
    UILabel *lab = [UILabel newLabByColor:kColor(0xE5D2C1) font:kGlobelRegularFont(13)];
    lab.text = @"虚位以待";
    self.userLab = lab;

    UILabel *lab2 = [UILabel newLabByColor:kColor(0xF3D19A) font:kGlobelRegularFont(13)];
    lab2.text = @"-";

    self.loveLab = lab2;

    

    [self addSubview:userImg];
    [self addSubview:img];
    [self addSubview:lab];
    [self addSubview:lab2];


    if (index == 0) {
        img.whc_Size(kScaleWidth(105), kScaleWidth(105)).whc_CenterX(0).whc_TopSpace(5);
        userImg.whc_Size(kScaleWidth(80), kScaleWidth(80));
        userImg.layer.cornerRadius = kScaleWidth(40);
    }else{
        img.whc_Size(kScaleWidth(84), kScaleWidth(84)).whc_CenterX(0).whc_TopSpace(kScaleWidth(80));
        userImg.whc_Size(kScaleWidth(60), kScaleWidth(60));
        userImg.layer.cornerRadius = kScaleWidth(30);
    }
    userImg.layer.masksToBounds = true;
    userImg.whc_CenterToView(CGPointZero, img);
    lab.whc_CenterX(0).whc_TopSpaceToView(12, userImg);
    lab2.whc_CenterX(0).whc_TopSpaceToView(5, lab);
    
}




@end



@interface QYCLA_TitleOfNobilityRankSubVC ()<JXPagerViewListViewDelegate,UITableViewDelegate,UITableViewDataSource>
@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@property(nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, strong) UIView *tableHeadView;

@property(nonatomic, copy) NSString *url;
@end

@implementation QYCLA_TitleOfNobilityRankSubVC

- (void)viewDidLoad {
    [super viewDidLoad];
    

    [self setupUI];
    [self getData];
}

- (void)clickRight {
    if (!self.url.isNotBlank) {
        return;
    }
    [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.url];
}

- (void)getData {
    MJWeakSelf
    [QYCLA_CommonRequestManager qyFunc_superUserRankingListWithParameters:@{@"type":self.isLast?kHMD("last"):kHMD("now"),kHMD("pagesize"):@(20)}  qySucHandler:^(id  _Nonnull responseObject) {

        NSArray *list = [responseObject objectForKey:@"list"];

        if ([responseObject objectForKey:kHMD("rule_url")]) {

            weakSelf.url = [responseObject objectForKey:kHMD("rule_url")];

        }
        weakSelf.dataSourceArray = list;
        [weakSelf.tableView reloadData];
        if (weakSelf.backUserData && [responseObject objectForKey:kHMD("user")]) {

            weakSelf.backUserData([responseObject objectForKey:kHMD("user")]);

        }
        for (int i = 0; i < weakSelf.dataSourceArray.count; i++) {
            if (i>2) {
                return;
            }
            NSDictionary *dic = list[i];
            QYCLA_TitleOfNobilityRankHeadView *view232 = [weakSelf.tableHeadView viewWithTag:i+10];
            [view232.userLab setText:dic[@"user_nickname"]];

            [view232.loveLab setText:[NSString stringWithFormat:@"%@",dic[@"score"]]];
            [view232.user_img qyFunc_setImageUserWithUrl:dic[@"user_avatar"]];

            view232.userId = dic[@"user_id"];

        }
    }];
}

- (void)setupUI {
    
    UITableView *tableView = [UITableView new];
    tableView.backgroundColor = [UIColor clearColor];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;

    [self.view addSubview:tableView];
    self.tableView = tableView;

    UIView *view1 = [UIView new];
    view1.frame = self.view.bounds;
    UIImageView *img = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("chrank_bg2")) qyFunc_defaultCapInsetsResizableImage]];

    [view1 addSubview:img];
    [img whc_AutoSize:0 top:0 right:0 bottom:0];
    [tableView setBackgroundView:view1];

    [tableView whc_AutoSize:0 top:0 right:0 bottom:0];
    
    UIImageView *img2 = [[UIImageView alloc]initWithImage:[kIMAGEMake(kHMD("chrank_bg4")) qyFunc_defaultCapInsetsResizableImage]];

    [self.view addSubview:img2];
    [img2 whc_AutoSize:kScaleWidth(1) top:0 right:kScaleWidth(1) bottom:0];

    UIView *fontvIEW=  [UIView new];
    fontvIEW.size = CGSizeMake(kWidth, kScaleWidth(75));
    tableView.tableFooterView = fontvIEW;
    
    UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kWidth, kScaleWidth(230))];
    tableView.tableHeaderView = view;
    self.tableHeadView = view;
    for (int i = 0; i<3; i++) {
        QYCLA_TitleOfNobilityRankHeadView *view2 = [[QYCLA_TitleOfNobilityRankHeadView alloc]initWithIndex:i];
        view2.tag = i+10;
        [view addSubview:view2];
        view2.whc_TopSpace(0).whc_BottomSpace(0).whc_Width(kWidth/3);
        if (i == 0) {
            view2.whc_CenterX(0);
        }else if (i == 1){
            view2.whc_CenterX(-kScaleWidth(110));
        }else{
            view2.whc_CenterX(kScaleWidth(110));
        }
    }

}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (self.dataSourceArray.count > 3) {
        return self.dataSourceArray.count -3;
    }
    return 0;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(80);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_CHRankSubCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_CHRankSubCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.backgroundColor = indexPath.row % 2==0?kColor(0x352A1D):[UIColor clearColor];
    cell.countLab.text = @(indexPath.row + 4).stringValue;

    NSDictionary *dic = self.dataSourceArray[indexPath.row +3];
    [cell.userLab setText:dic[@"user_nickname"]];

    [cell.loveLab setText:[NSString stringWithFormat:@"%@",dic[@"score"]]];
    [cell.user_img qyFunc_setImageUserWithUrl:dic[@"user_avatar"]];


    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSDictionary *dic = self.dataSourceArray[indexPath.row +3];
    if ([dic objectForKey:@"user_id"]) {

        [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:[dic objectForKey:@"user_id"]];

    }
}


- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UIScrollView *)listScrollView {
    return self.tableView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))qyParm_callback {
    self.scrollCallback = qyParm_callback;
}

- (UIView *)listView{
    return self.view;
}

@end
