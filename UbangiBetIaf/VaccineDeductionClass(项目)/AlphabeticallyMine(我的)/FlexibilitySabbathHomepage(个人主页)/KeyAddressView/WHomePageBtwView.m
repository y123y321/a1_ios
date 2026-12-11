
#import "WHomePageBtwView.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_WHomePageBtwCell.h"
#import "QYCLA_WHPBtwDetailView.h"
#import "QYCLA_WHPBtwMgrVC.h"
#import "QYCLA_NavigationController.h"
#import "HWPanModal.h"

#import "SDCycleScrollView.h"
#import "QYCLA_WHomePageBtwHeadCell.h"
#import "QYCLA_WHPBtwMgrModel.h"
#import "QYCLA_WHPBtwAddVC.h"
#import <LEEAlert.h>
#import "QYCLA_WHPUserIconView.h"
#import "TFBtwAllViewController.h"
#import "TFBtwMyRelationViewController.h"
#import "TFRelationTableViewCell.h"
#import "TFBtwRelationModel.h"

@interface WHomePageBtwView()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic,weak)  UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataArr;
@property(nonatomic, weak) UILabel *qyParm_titleLab;
@property(nonatomic, strong) QYCLA_UserModel *user;

@end


@implementation WHomePageBtwView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.backgroundColor = kBackgroundColor;
        self.dataArr =[NSMutableArray array];
        [self setupUI];
    }
    return self;
}




-(void)lookAllClick{
    
    TFBtwMyRelationViewController *vc = [TFBtwMyRelationViewController new];
    vc.user = self.user;
    vc.intimacy_category_id = @"";
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc  animated:true];
    
  
}
- (void)setupUI {
    
    
    UIImageView *imgBG = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"btw_all_bg"]];
    imgBG.userInteractionEnabled = true;
    [self addSubview:imgBG];
    [imgBG mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.right.offset(-kScaleWidth(16));
        make.height.offset(kScaleWidth(44));
        make.top.offset(kScaleWidth(0));
    }];
    
    kWeakSelf
    [imgBG addGestureRecognizer:[[UITapGestureRecognizer alloc] initWithActionBlock:^(id  _Nonnull sender) {
        TFBtwAllViewController *vc = [TFBtwAllViewController new];
        vc.user = weakSelf.user;
        [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc  animated:true];
    }]];
    
    UILabel *lab = [UILabel new];
    lab.textColor  = kTitleColor222;
    lab.font = kGlobelMediumFont(14);
    [self addSubview:lab];
    lab.text = @"我的关系";
    self.qyParm_titleLab = lab;
    [lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.offset(kScaleWidth(16));
        make.top.equalTo(imgBG.mas_bottom).offset(kScaleWidth(12));
        make.height.offset(kScaleWidth(20));
    }];

    
    UIButton *allBtn = [[UIButton alloc] init];
    [allBtn setTitle:@"查看全部" forState:UIControlStateNormal];
    [allBtn setTitleColor:kColor(0x9B9EA3) forState:UIControlStateNormal];
    allBtn.titleLabel.font = kGlobelRegularFont(11);
    [allBtn addTarget:self action:@selector(lookAllClick) forControlEvents:UIControlEventTouchUpInside];
    [self addSubview:allBtn];
    [allBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.offset(-kScaleWidth(16));
        make.centerY.equalTo(lab);
    }];
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero];
    tableView.scrollEnabled = false;
    tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
    tableView.backgroundColor = kBackgroundColor;
    tableView.delegate = self;
    tableView.dataSource = self;
    [tableView registerClass:[TFRelationTableViewCell class] forCellReuseIdentifier:@"TFRelationTableViewCell"];
    self.tableView = tableView;
    [self addSubview:tableView];
    [tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self);
        make.top.equalTo(lab.mas_bottom).offset(kScaleWidth(10));
    }];
}

-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArr.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    TFBtwRelationModel * model = [self.dataArr ls_objectAtIndex:indexPath.row];
    
    if (model.user_intimacys.count >1){
        return kScaleWidth(154);
    }
    return kScaleWidth(110);
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 0.0000001;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.0000001;
}
-(UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath{
    TFRelationTableViewCell * cell = [tableView dequeueReusableCellWithIdentifier:@"TFRelationTableViewCell" forIndexPath:indexPath];
    [cell initData:[self.dataArr ls_objectAtIndex:indexPath.row] user:self.user];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    TFBtwRelationModel * model = [self.dataArr ls_objectAtIndex:indexPath.row];
    TFBtwMyRelationViewController *vc = [TFBtwMyRelationViewController new];
    vc.user = self.user;
    vc.intimacy_category_id = model.intimacy_category_id;
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor].navigationController pushViewController:vc  animated:true];
}

- (void)btwSetArray:(NSArray *)arr user:(QYCLA_UserModel *)user{
    
    self.user = user;
    self.dataArr = [NSMutableArray arrayWithArray:arr];
    [self.tableView reloadData];
    self.qyParm_titleLab.text = [NSString stringWithFormat:@"我的关系(%@)",@(arr.count).stringValue];
    
    CGFloat height = 0;
    for (TFBtwRelationModel * model in self.dataArr) {
        if (model.user_intimacys.count >1) {
            height = height + kScaleWidth(154);
        }else{
            height = height + kScaleWidth(110);
        }
    }
    self.whc_Height(height + kScaleWidth(90));
}

- (void)pushAdd {
    QYCLA_WHPBtwAddVC *vc = [QYCLA_WHPBtwAddVC new];
    vc.user = self.user;
    QYCLA_NavigationController *nav = [QYCLA_NavigationController rootVC:vc];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:nav];
}

- (void)touchuJCGX {
    QYCLA_WHPBtwAddVC *vc = [QYCLA_WHPBtwAddVC new];
    vc.user = self.user;
    QYCLA_NavigationController *nav = [QYCLA_NavigationController rootVC:vc];
    [[QYCLA_YZEGlobalTool qyFunc_findCurrentViewControllor] presentPanModal:nav];
}

- (void)dealloc{

}

@end
