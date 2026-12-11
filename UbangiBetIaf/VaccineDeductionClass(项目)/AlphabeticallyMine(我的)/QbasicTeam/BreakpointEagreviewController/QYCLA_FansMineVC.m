
#import "QYCLA_FansMineVC.h"
#import "WHC_AutoLayout.h"
#import "UIScrollView+EmptyDataSet.h"
#import "QYCLA_FansVM.h"
#import "QYCLA_FansteamModel.h"
#import "QYCLA_FansTeamCell.h"
#import "QYCLA_SetFanstemnameView.h"
#import <LEEAlert.h>

#import "QYCLA_PlaceholderTextView.h"

@interface QYCLA_FansMineVC ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource>
@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, weak) UILabel *countLab;
@property (nonatomic, weak) UIButton *teamNameBtn;

@property (nonatomic, strong) NSMutableArray *dataSourceArray;
@property(nonatomic, strong) QYCLA_FansteamModel *detailModel;
@property (nonatomic, weak) UISwitch *qyParm_switchButton;

@end

@implementation QYCLA_FansMineVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
    if ([[QYCLA_UserDefaults qyFunc_getUserModel].show_fans_group     isEqualToString:@"N"]) {

        UILabel *lab = [UILabel newLabByColor:kTitleColor666 font:kGlobelMediumFont(15)];
        lab.text = @"开播后才能创建粉丝团哦";
        [self.view addSubview:lab];
        lab.whc_Center(0, 0);
    }else{
        [self qyFunc_setupUI];
        [self reloadData];
    }
}

- (void)qyFunc_setupUI {
    UIView *hview = [UIView new];
    hview.backgroundColor = kWhiteColor;
    [self.view addSubview:hview];
    QYCLA_BUserImageView *ani = [QYCLA_BUserImageView new];
    ani.contentMode = UIViewContentModeScaleAspectFill;

    [ani qyFunc_setImageWithUrl:[QYCLA_UserDefaults qyFunc_getUserModel].user_avatar];
    [hview addSubview:ani];
    UILabel *lab = [UILabel newLabByColor:kTitleColor222 font:kGlobelRegularFont(14)];
    lab.text = [QYCLA_UserDefaults qyFunc_getUserModel].user_nickname;
    [hview addSubview:lab];
    
    UIButton *rightbNT = [UIButton newBtnByPram:kThemeColor font:kGlobelRegularFont(14) title:@"  设置粉丝团名称  "];
    [hview addSubview:rightbNT];
    [rightbNT addTarget:self action:@selector(touchSetting) forControlEvents:UIControlEventTouchUpInside];
    self.teamNameBtn = rightbNT;
    
    kCornerViewBorderRadius(hview, kScaleWidth(12), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(ani, kScaleWidth(24), 0, [UIColor clearColor]);
    kCornerViewBorderRadius(rightbNT, kScaleWidth(15), 1, kThemeColor);

    hview.whc_Size(kScaleWidth(343), kScaleWidth(80)).whc_CenterX(0).whc_TopSpace(5);
    ani.whc_Size(kScaleWidth(48), kScaleWidth(48)).whc_CenterY(0).whc_LeftSpace(kMargin16);
    lab.whc_CenterY(0).whc_LeftSpaceToView(8, ani);
    rightbNT.whc_CenterY(0).whc_RightSpace(kMargin16).whc_Height(kScaleWidth(30)).whc_WidthAuto();

    UIView *footView = [UIView new];
    footView.backgroundColor = kWhiteColor;
    [self.view addSubview:footView];
    footView.whc_BottomSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(72));
    UILabel *lab232 = [UILabel new];
    [footView addSubview:lab232];
    lab232.whc_CenterY(0).whc_LeftSpace(kMargin16);
    NSMutableAttributedString *att1 = [QYCLA_YZEGlobalTool qyFunc_markString:@"粉丝榜" color:kTitleColor222 font:kGlobelRegularFont(14)];
    [att1 appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"（关闭后别人不可查看粉丝成员）" color:kTitleColor999 font:kGlobelRegularFont(12)]];
    lab232.attributedText = att1;
    
    UISwitch *qyParm_switchButton = [[UISwitch alloc] init];
    qyParm_switchButton.onTintColor = kGreenColor;
    qyParm_switchButton.tintColor = kColor(0xf0f0f0);
    [qyParm_switchButton addTarget:self action:@selector(switchAction:) forControlEvents:UIControlEventValueChanged];
    [footView addSubview:qyParm_switchButton];
    self.qyParm_switchButton = qyParm_switchButton;
    qyParm_switchButton.whc_RightSpace(kMargin16).whc_CenterY(0);
    
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.emptyDataSetSource = self;

    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    [self.view addSubview:tableView];
    self.tableView = tableView;

    
    tableView.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(kMargin16, hview).whc_BottomSpaceToView(-kScaleWidth(25), footView);
    
    kCornerViewBorderRadius(tableView, kScaleWidth(12), 0, kWhiteColor);

}

- (void)reloadData {
    NSDictionary *parm = @{kHMD("to_user_id"):[QYCLA_UserDefaults qyFunc_getUserModel].user_id,

                           @"category":@"all",
                           @"page":@(1),
                           @"pagesize":@(9999)};
    MJWeakSelf
    [QYCLA_FansVM getFansInfoSuc:parm qySucHandler:^(id  _Nonnull result) {

        QYCLA_FansteamModel *model = [QYCLA_FansteamModel yy_modelWithDictionary:result[@"d"]];

        if ([model.group_info.can_edit_name isEqualToString:@"Y"]) {

            
        }else{
            [weakSelf.teamNameBtn setTitle:[NSString stringWithFormat:@"  %@  ",model.group_info.group_name] forState:UIControlStateNormal];
        }
        weakSelf.detailModel = model;
        [weakSelf.dataSourceArray removeAllObjects];
        [weakSelf.dataSourceArray addObjectsFromArray:model.list];
        [weakSelf.tableView reloadData];
        [weakSelf reloadView];
    } qyParm_endRefresh:^{
    } tableView:self.tableView];
}

- (void)reloadView {
    UIWindow *wind = [LEEAlert getAlertWindow];
    self.countLab.text = [NSString stringWithFormat: @"粉丝列表(%@人)",@(self.detailModel.group_info.fans_total_number).stringValue];
    self.qyParm_switchButton.on = [self.detailModel.group_info.fans_group_show isEqualToString:@"Y"];

}

- (void)switchAction:(UISwitch *)sender {
    [QYCLA_FansVM fansSetHideInfoSuc:[QYCLA_UserDefaults qyFunc_getUserModel].user_id qySucHandler:^(id  _Nonnull result) {
        [self reloadData];
    }];
}

- (void)touchSetting {
//    if ([self.detailModel.group_info.can_edit_name isEqualToString:@"Y"]) {

    BOOL isHaveName = false;
    if ([self.detailModel.group_info.can_edit_name isEqualToString:@"Y"]) {
        isHaveName = true;
    }

    
        UIView *view = [[UIView alloc]initWithFrame:CGRectMake(0, 0, kScaleWidth(340), kScaleWidth(280))];
        view.backgroundColor = [UIColor whiteColor];
        
    NSMutableAttributedString *atr = [QYCLA_YZEGlobalTool qyFunc_markString:isHaveName?@"设置粉丝团名称":@"修改粉丝团名称" color:kTitleColor222 font:kGlobelMediumFont(16)];
//        [atr appendAttributedString:[QYCLA_YZEGlobalTool qyFunc_markString:@"团名仅能设置1次，不可修改" color:kTitleColor999 font:kGlobelRegularFont(12)]];
        atr.yy_lineSpacing = 8;
        atr.yy_alignment = NSTextAlignmentCenter;
        UILabel *lab = [UILabel new];
        lab.numberOfLines = 0;
        lab.attributedText = atr;
        [view addSubview:lab];
        lab.whc_CenterX(0).whc_TopSpace(kMargin16);
        kCornerViewBorderRadius(view, 10, 0, [UIColor clearColor]);

        UIButton *but = [UIButton new];
        [but setTitle:@"完成" forState:UIControlStateNormal];
        [but setBackgroundColor:kThemeColor];
        [but setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        [view addSubview:but];
        kCornerViewBorderRadius(but, 19, 0, [UIColor clearColor]);
        but.whc_BottomSpace(11).whc_Width(kScaleWidth(240)).whc_Height(38).whc_CenterX(0);

        
        QYCLA_PlaceholderTextView *qyParm_signatureTV = [[QYCLA_PlaceholderTextView alloc] init];
        qyParm_signatureTV.textContainerInset = UIEdgeInsetsMake(8, 10, 8, 10);
        qyParm_signatureTV.layer.cornerRadius = 6;
        qyParm_signatureTV.backgroundColor = kBackgroundColor;
        qyParm_signatureTV.placeholder = isHaveName?@"取一个属于自己的粉团名吧~":self.detailModel.group_info.group_name;
        qyParm_signatureTV.qyParm_placeholderColor = kTitleColor999;
        qyParm_signatureTV.maxNumberOfWords = 4;
        qyParm_signatureTV.showTips = YES;
        qyParm_signatureTV.font = kGlobelRegularFont(14);
        qyParm_signatureTV.textColor = kTitleColor222;
        [view addSubview:qyParm_signatureTV];

        qyParm_signatureTV.whc_LeftSpace(kMargin16).whc_RightSpace(kMargin16).whc_TopSpaceToView(10, lab).whc_BottomSpaceToView(-kScaleWidth(20), but);


        
        [LEEAlert alert].config
        .LeeBackGroundColor([UIColor clearColor])
        .LeeHeaderColor([UIColor clearColor])
        .LeeAddCustomView(^(LEECustomView *custom) {
            custom.view = view;
        })
        .LeeMaxWidth(kScaleWidth(340))
        .LeeClickBackgroundClose(true)
        .LeeShow();
        
        
        [but addBlockForControlEvents:UIControlEventTouchUpInside block:^(id  _Nonnull sender) {
            if (qyParm_signatureTV.text.isNotBlank && qyParm_signatureTV.text.length > 0) {
                [QYCLA_FansVM fansSetNameInfoSuc:qyParm_signatureTV.text qySucHandler:^(id  _Nonnull result) {
                    [LEEAlert closeWithCompletionBlock:^{
                        [self reloadData];
                    }];
                }];
            }else{
            }
        }];
        

//    }
}


- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 1;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return kScaleWidth(68);
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *identifier = @"cell";
    QYCLA_FansTeamCell *cell = [tableView dequeueReusableCellWithIdentifier:identifier];
    if (!cell) {
        cell = [[QYCLA_FansTeamCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:identifier];
    }
    cell.isEdit = true;
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    [cell cellsetModel:self.dataSourceArray[indexPath.row]];
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    WQWFansListModel *model = self.dataSourceArray[indexPath.row];
    [QYCLA_YZEGlobalTool qyFunc_pushUserHomePage:model.user_id];
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    UIView *view = [UIView new];
    UILabel *lab = [UILabel newLabByColor:kTitleColor999 font:kGlobelRegularFont(14)];
    lab.text = [NSString stringWithFormat: @"粉丝列表(%@人)",@(self.detailModel.group_info.fans_total_number).stringValue];
    [view addSubview:lab];
    lab.whc_LeftSpace(kMargin16).whc_CenterY(0);
    self.countLab = lab;
    return view;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return kScaleWidth(48);
}

- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView{
    
    NSString *text = @"没有看到粉丝哦～";
    NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:text];
    string.yy_color = kTitleColor999;
    string.yy_font = kGlobelRegularFont(12);
    return string;
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kListNullImage;

}

- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return 20;
}


- (UIView *)listView{
    return self.view;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    return _dataSourceArray;
}


@end
