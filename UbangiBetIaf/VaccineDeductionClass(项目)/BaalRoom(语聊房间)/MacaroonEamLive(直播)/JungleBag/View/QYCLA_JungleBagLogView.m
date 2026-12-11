//
//  QYCLA_JungleBagLogView.m
//  QYPUCT
//
//  Created by wqw on 2022/4/20.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_JungleBagLogView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_JungleBagLogCell.h"
#import "QYCLA_LiveJungleBagVM.h"
#import "UIScrollView+EmptyDataSet.h"


@interface QYCLA_JungleBagLogView()<UITableViewDataSource,UITableViewDelegate,DZNEmptyDataSetSource>

@property(nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *dataSourceArray;

@end

@implementation QYCLA_JungleBagLogView


- (instancetype)init
{
    self = [super init];
    if (self) {
        self.size = CGSizeMake(kScaleWidth(335), kScaleWidth(405));
        [self setupView];
    }
    return self;
}

- (void)setIsMylive:(BOOL)isMylive{
    _isMylive = isMylive;
    [self getdata];
}

- (void)getdata {
    
    MJWeakSelf
    [QYCLA_LiveJungleBagVM qyFunc_openLuckyBagLogWithParameters:@{@"type":self.isMylive?@"get": @"send"} qySucHandler:^(id  _Nonnull responseObject) {
        weakSelf.dataSourceArray = [NSArray yy_modelArrayWithClass:[QYCLA_JungleBagLogModel class] json:[responseObject objectForKey:@"list"]];
        [weakSelf.tableView reloadData];
    }];
}


- (void)setupView {
    UIImageView *bgimg = [[UIImageView alloc]initWithImage:[UIImage imageWithGradualChangingColor:^(QQGradualChangingColor *graColor) {
        graColor.type = QQGradualChangeTypeUpToDown;
        graColor.fromColor = kColor(0x02B661);
        graColor.toColor = kColor(0x00BB89);
    } size:self.size cornerRadius:QQRadiusMake(12, 12, 0, 0)]];
    bgimg.layer.cornerRadius = 12;
    bgimg.layer.borderColor = kColor(0xFFE81D).CGColor;
    bgimg.layer.borderWidth = 1;
    [self addSubview:bgimg];
    [bgimg whc_AutoSize:0 top:0 right:0 bottom:-12];
    
    UILabel *tiokab = [UILabel newLabByColor:kColor(0x006949) font:kGlobelRegularFont(12)];
    tiokab.text = @"只展示最近100条中奖记录";
    [self addSubview:tiokab];
    tiokab.whc_CenterX(0).whc_TopSpace(kScaleWidth(11));
    
    UIImage *imgg = kIMAGEMake(@"jungle_rc_top");
    UIImageView *righgggim = [[UIImageView alloc] initWithImage:imgg];
    UIImageView *righgggim2 = [[UIImageView alloc] initWithImage:[UIImage imageWithCGImage:imgg.CGImage scale:imgg.scale orientation:UIImageOrientationDown]];
    [self addSubview:righgggim];
    [self addSubview:righgggim2];
    righgggim.whc_CenterYToView(0, tiokab).whc_LeftSpaceToView(5, tiokab).whc_Size(kScaleWidth(62), kScaleWidth(2));
    righgggim2.whc_SizeEqualView(righgggim).whc_CenterYToView(0, righgggim).whc_RightSpaceToView(5, tiokab);
    
    
    UIButton *colose = [UIButton new];
    [colose addTarget:self action:@selector(touchColose) forControlEvents:UIControlEventTouchUpInside];
    [colose setImage:[kIMAGEMake(@"navigationbar_close") kkkimageWithTintColor:kColor(0x006949)] forState:UIControlStateNormal];
    [self addSubview:colose];
    colose.whc_SizeWH(kScaleWidth(20)).whc_RightSpace(10).whc_TopSpace(10);
    
    
    
    [self addSubview:self.tableView];
    [self.tableView whc_AutoSize:0 top:kScaleWidth(38) right:0 bottom:0];
}

- (void)touchColose {
    [QYCLA_YZEGlobalTool qyFunc_closeLee];
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_JungleBagLogModel *modle = self.dataSourceArray[indexPath.row];
    NSInteger line = ceil(modle.user_jungle_star_log_detail.count / 4.0);
    return kScaleWidth(70 * line + 75);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_JungleBagLogCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_JungleBagLogCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.backgroundColor = [UIColor clearColor];
    
    [cell ksetDataModel:self.dataSourceArray[indexPath.row] :self.isMylive];
    
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_JungleBagLogModel *model = self.dataSourceArray[indexPath.row];
    NSMutableDictionary *parameters = [NSMutableDictionary dictionary];
    parameters[@"user_id"] = model.user_id;
    [QYCLA_MGJRouter openURL:qyParm_MCORoomViewCardRouter withUserInfo:[parameters copy] completion:nil];
}


- (UITableView *)tableView{
    if (!_tableView) {
        UITableView *tableView = [UITableView new];
        tableView.delegate = self;
        tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tableView.dataSource = self;
        tableView.showsVerticalScrollIndicator = false;
        [tableView registerClass:[QYCLA_JungleBagLogCell class] forCellReuseIdentifier:@"cell"];
        tableView.backgroundColor = [UIColor clearColor];
        tableView.emptyDataSetSource = self;
        _tableView = tableView;
    }
    return _tableView;
}

- (NSArray *)dataSourceArray{
    if (!_dataSourceArray) {
        _dataSourceArray = [NSArray array];
    }
    return _dataSourceArray;;
}


- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    return [QYCLA_YZEGlobalTool qyFunc_markString:@"这片荒土什么也没有" color:kColor(0x006949)  font:kRegularF14];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

    
}


@end
