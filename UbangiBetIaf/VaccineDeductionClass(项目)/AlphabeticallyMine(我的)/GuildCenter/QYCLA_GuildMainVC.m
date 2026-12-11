
#import "QYCLA_GuildMainVC.h"
#import "WHC_AutoLayout.h"
#import "QYCLA_GuildCell.h"
#import "QYCLA_GuildBaseModel.h"


#import "QYCLA_GuildEditInfoVC.h"
#import "QYCLA_GuildDetailVC.h"
#import "JXCategoryListContainerView.h"

#import "QYCLA_SearchNavigationBar.h"
#import "UIScrollView+EmptyDataSet.h"

@interface QYCLA_GuildMainVC ()<UITableViewDelegate,UITableViewDataSource,UITextFieldDelegate,JXCategoryListContentViewDelegate,YZESearchNavigationBarDelegate,DZNEmptyDataSetSource, DZNEmptyDataSetDelegate>

@property (nonatomic, strong) UITableView *tableView;
@property(nonatomic, strong) NSMutableArray *dataSource;
@property (nonatomic, assign) NSInteger page;
@property (nonatomic, weak)UITextField *qyParm_searchTF;

@property(nonatomic, strong) QYCLA_GuildUrlModel *model;

//@property(nonatomic, strong) NSMutableArray *searchDataSource;

@property (nonatomic, weak) QYCLA_SearchNavigationBar *searchBar;
@property(nonatomic, copy) NSString *keyword;

@end

@implementation QYCLA_GuildMainVC


//- (NSMutableArray *)searchDataSource{
//    if(!_searchDataSource){
//        _searchDataSource = [NSMutableArray array];
//    }
//    return _searchDataSource;
//}

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
        
    self.keyword = @"";
    [self setupView];
    [self getData];
    
    
}



- (void)getData {
    NSDictionary *parm = @{};
    if(self.isSearch){
        parm = @{@"keyword":self.keyword};
    }else{
        parm = @{@"type":self.index==0?@"month":@"week"};
    }
    [QYCLA_CommonRequestManager qyFunc_organizationRankingWithParameters:parm qySucHandler:^(id  _Nonnull responseObject) {
        NSArray *arr1 = [NSArray yy_modelArrayWithClass:[QYCLA_GuildDetailModel class] json:[responseObject[@"list"]yy_modelToJSONString]];

        self.dataSource = arr1;
        [self.tableView reloadData];
        self.model = [QYCLA_GuildUrlModel yy_modelWithDictionary:responseObject];
        self.ruleUrl = self.model.organization_power_url;
    }];
}

- (void)touchTop:(UIButton *)sender {
    if (!self.model) {
        return;
    }
    if (sender.tag == 1) {
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.model.apply_for_create_url];
    }else if (sender.tag == 2){
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.model.organization_power_url];
    }else{
        [QYCLA_YZEGlobalTool qyFunc_pushWebVC:self.model.organization_boot_url];
    }
}

- (void)setupView {
    
    if (self.isSearch) {
        self.gk_navTitle = @"搜索公会";
        QYCLA_SearchNavigationBar *searchBar = [[QYCLA_SearchNavigationBar alloc] init];
        searchBar.backgroundColor = UIColor.whiteColor;
        searchBar.delegate = self;
        [self.view addSubview:searchBar];
        self.searchBar = searchBar;
        [self.searchBar qyFunc_updatePlaceHolder:@"输入公会名称"];
        [searchBar.qyParm_searchButton removeAllTargets];
        [searchBar.qyParm_searchButton addTarget:self action:@selector(touchSearch) forControlEvents:UIControlEventTouchUpInside];
        [searchBar.qyParm_searchButton setTitle:@"搜索" forState:UIControlStateNormal];
        [searchBar.qyParm_searchButton setTitleColor:kTitleColor999 forState:UIControlStateNormal];
        searchBar.whc_LeftSpace(0).whc_RightSpace(0).whc_TopSpace(kNavigationBarHeight).whc_Height(kScaleWidth(50));

    }else{
        
        
        UIImageView *imgtop = [UIImageView qyFunc_markImageByName:[NSString stringWithFormat:@"guild_ranktopbg%@",@(self.index+1).stringValue]];

        [self.view addSubview:imgtop];
        imgtop.whc_TopSpace(0).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(111));

        
        
        UIView *headView = [UIView new];
//        CGFloat left = kMargin16;
//        for (NSInteger i = 1; i<4; i++) {
//            UIButton *but1 = [UIButton new];
//            [but1 setBackgroundImage:kIMAGEMake(kstrForMat(kHMD("guild_bt"), @(i).stringValue)) forState:UIControlStateNormal];
//
//            [headView addSubview:but1];
//            but1.whc_Size(kScaleWidth(109), kScaleWidth(52)).whc_LeftSpace(left).whc_TopSpace(kMargin16);
//            [but1 addTarget:self action:@selector(touchTop:) forControlEvents:UIControlEventTouchUpInside];
//            but1.tag = i;
//            left += kScaleWidth(109+8);
//        }
//        [self.view addSubview:headView];
//        headView.whc_TopSpaceToView(0, imgtop).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(30 + 88));
//        headView.whc_TopSpaceToView(0, imgtop).whc_LeftSpace(0).whc_RightSpace(0).whc_Height(kScaleWidth(30 + 48));
        
        
//
//        UILabel *lab2 = [UILabel newLabByColor:kTitleColor999 font:kGlobelMediumFont(14)];
//        lab2.text = @"公会排行榜";
//        [headView addSubview:lab2];
////        lab2.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(88));
//        lab2.whc_LeftSpace(kMargin16).whc_TopSpace(kScaleWidth(5));
//
//        CGFloat searchH = kScaleWidth(38);
//        UITextField *qyParm_searchTF = [[UITextField alloc] init];
//        qyParm_searchTF.delegate = self;
//        qyParm_searchTF.layer.cornerRadius = searchH*0.5;
//        qyParm_searchTF.layer.masksToBounds = YES;
//        qyParm_searchTF.textColor = kTitleColor999;
//        qyParm_searchTF.placeholder = @"搜索公会名称";
//        qyParm_searchTF.font = kGlobelRegularFont(12);
//        qyParm_searchTF.returnKeyType = UIReturnKeySearch;
//        qyParm_searchTF.backgroundColor = kBackgroundColor;
//
//        qyParm_searchTF.leftViewMode = UITextFieldViewModeAlways;
//        UIView *leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, kScaleWidth(15), searchH)];
//        qyParm_searchTF.leftView = leftView;
//
//        [headView addSubview:qyParm_searchTF];
//
//        self.qyParm_searchTF = qyParm_searchTF;
//
//        qyParm_searchTF.whc_LeftSpace(kMargin16).whc_TopSpaceToView(kScaleWidth(10), lab2).whc_Size(kWidth - kMargin16 - kScaleWidth(64), searchH);
//
//
//        UIButton *cancelSearchBtn = [UIButton buttonWithType:UIButtonTypeCustom];
//        [cancelSearchBtn setTitle:@"取消" forState:UIControlStateNormal];
//        [cancelSearchBtn setTitleColor:kTitleColor999 forState:UIControlStateNormal];
//        cancelSearchBtn.titleLabel.font = kGlobelMediumFont(16);
//        [cancelSearchBtn addTarget:self action:@selector(cancelSearch) forControlEvents:UIControlEventTouchUpInside];
//        [headView addSubview:cancelSearchBtn];
//
//        cancelSearchBtn.whc_LeftSpaceToView(0, qyParm_searchTF).whc_CenterYToView(0, qyParm_searchTF).whc_Size(kScaleWidth(64), searchH);
    }
    
    UIView *lastView = self.view.subviews.lastObject;
    [self.view addSubview:self.tableView];
    self.tableView.whc_TopSpaceToView(0, lastView).whc_LeftSpace(0).whc_RightSpace(0).whc_BottomSpace(0);
}


- (void)touchSearch {
    [self qyFunc_searchBar:self.searchBar didClickToSearch:self.searchBar.qyParm_searchTF.text];
    [self.searchBar.qyParm_searchTF resignFirstResponder];
}



- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar didClickToSearch:(NSString *)qyParm_searchString {
    
    if (!qyParm_searchString.isNotBlank) {
        return;
    }
//    [QYCLA_SearchTool qyFunc_storeHistory:qyParm_searchString];
    
    [self qyFunc_searchWithSearchString:qyParm_searchString];
//    self.qyParm_historyView.hidden = YES;
//    [self.qyParm_historyView qyFunc_updateHistory];
}

- (void)qyFunc_searchBar:(QYCLA_SearchNavigationBar *)searchBar textDidChanged:(NSString *)qyParm_searchString {
    
}

- (void)qyFunc_searchWithSearchString:(NSString *)qyParm_searchString {
    
    self.keyword = qyParm_searchString;

    [self getData];
    
}


- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
//    if(self.isSearching){
//        return self.searchDataSource.count;
//    }
    
    return self.dataSource.count;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    QYCLA_GuildCell *cell = [QYCLA_GuildCell qyFunc_cellWithTableView:tableView];
    
    if(self.isSearch){
        [cell cellsetDataModel:self.dataSource[indexPath.row] withIndex:-1];
    }else{
        
        [cell cellsetDataModel:self.dataSource[indexPath.row] withIndex:indexPath.row];
   
    }
    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_GuildDetailModel *model = self.dataSource[indexPath.row];
    
//    if(self.isSearching){
//        model = self.searchDataSource[indexPath.row];
//    }
    QYCLA_GuildDetailVC *vc = [QYCLA_GuildDetailVC new];
    vc.orgID = model.organization_id;
    [self.navigationController pushViewController:vc animated:true];
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return kScaleWidth(84);
}

- (NSMutableArray *)dataSource{
    if (!_dataSource) {
        _dataSource = @[].mutableCopy;
    }
    return _dataSource;
}



- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc] init];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.showsVerticalScrollIndicator = false;
        _tableView.showsHorizontalScrollIndicator = false;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;

    }
    return _tableView;
}



- (NSAttributedString *)titleForEmptyDataSet:(UIScrollView *)scrollView
{
    NSString *text = @"未搜索到相关的信息，请检查公会名称~";
    UIFont *font = kGlobelRegularFont(12);
    NSMutableDictionary *attributedString = [[NSMutableDictionary alloc]init];
    [attributedString setObject:font forKey:NSFontAttributeName];
    return [[NSAttributedString alloc]initWithString:text attributes:attributedString];
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView {
    return kIMAGEMake(@"live_main_list_null");
    
}



-(void)cancelSearch{
//    self.isSearching = NO;
//    self.qyParm_searchTF.text = @"";
//    [self.qyParm_searchTF resignFirstResponder];
    
//    [self.searchDataSource removeAllObjects];
//    [self.tableView reloadData];
}


- (BOOL)textFieldShouldReturn:(UITextField *)textField{
    
    if(textField.text.length > 0){
//        [self.searchDataSource removeAllObjects];
        
//        for (QYCLA_GuildDetailModel *model in self.dataSource) {
//            if([model.organization_name containsString:textField.text]){
//                [self.searchDataSource addObject:model];
//            }
//        }
//        self.isSearching = YES;
//        [self.tableView reloadData];
        self.keyword = textField.text;
        [self getData];
    }else{
        
        [self cancelSearch];
    }
    
    return YES;
}

@end
