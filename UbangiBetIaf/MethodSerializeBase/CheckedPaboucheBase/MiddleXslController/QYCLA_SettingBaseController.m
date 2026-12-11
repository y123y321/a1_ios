
#import "QYCLA_SettingBaseController.h"

@interface QYCLA_SettingBaseController ()

@end

@implementation QYCLA_SettingBaseController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = kBackgroundColor;
    
    [self qyFunc_setUpView];
    
    [self qyFunc_setUpItems];
}

- (void)qyFunc_setUpItems {
    
}




- (void)qyFunc_setUpView {
    
    UITableView *tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStyleGrouped];
    [tableView qyFunc_contentInsetAdjustmentBehavior];
    tableView.contentInset = UIEdgeInsetsMake(12, 0, 0, 0);
    tableView.dataSource = self;
    tableView.delegate = self;
    tableView.separatorColor = kLineColor;
    [self.view addSubview:tableView];
    self.tableView = tableView;
    tableView.tableFooterView = [UIView new];
    
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    
    return self.dataSourceArray.count;
    
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[section];
    
    return sectionModels.items.count;
    
}


- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[indexPath.section];
    
    QYCLA_SettingBaseLayout *baseLayout = sectionModels.items[indexPath.row];
    QYCLA_SettingBaseCell *cell = nil;
    
    
    if ([baseLayout isKindOfClass:[QYCLA_AlbumLayout class]]) {
        
        cell = [QYCLA_AlbumCell qyFunc_cellWithTableView:tableView];
        
    } else if ([baseLayout isKindOfClass:[QYCLA_VoiceSignatureLayout class]]) {
        
        cell = [QYCLA_VoiceSignatureCell qyFunc_cellWithTableView:tableView];
        
    } else if ([baseLayout isKindOfClass:[QYCLA_AvatarBaseLayout class]]) {
        
        cell = [QYCLA_AvatarBaseCell qyFunc_cellWithTableView:tableView];
        
    } else if ([baseLayout isKindOfClass:[QYCLA_StatusBaseLayout class]]) {
        
        cell = [QYCLA_StatusBaseCell qyFunc_cellWithTableView:tableView];
        
    } else if ([baseLayout isKindOfClass:[QYCLA_IconBaseLayout class]]) {
        
        cell = [QYCLA_IconBaseCell qyFunc_cellWithTableView:tableView];
        
    } else if ([baseLayout isKindOfClass:[QYCLA_SwitchBaseLayout class]]) {
        
        cell = [QYCLA_SwitchBaseCell qyFunc_cellWithTableView:tableView];
        
    } else {
        
        cell = [QYCLA_SettingBaseCell qyFunc_cellWithTableView:tableView];
        
    }
    [cell qyFunc_setCellDataWithLayout:baseLayout];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    return cell;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[indexPath.section];
    
    QYCLA_SettingBaseLayout *baseLayout = sectionModels.items[indexPath.row];
    
    QYCLA_SettingBaseModel *qyParm_baseModel = baseLayout.qyParm_baseModel;
    
    if (qyParm_baseModel.operationBlock) {
        
        qyParm_baseModel.operationBlock(qyParm_baseModel, indexPath);
    }
    
    if (qyParm_baseModel.descVc) {
        UIViewController *vc = [[qyParm_baseModel.descVc alloc] init];
        
        [self.navigationController pushViewController:vc animated:YES];
    }
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[indexPath.section];
    
    QYCLA_SettingBaseLayout *layoutModel = sectionModels.items[indexPath.row];
    
    return layoutModel.cellHeight;
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section {
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[section];
    return sectionModels.headHeight;
    
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section {
   QYCLA_SectionModel *sectionModels = self.dataSourceArray[section];
    UIView *qyParm_headerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.bounds.size.width, sectionModels.headHeight)] ;
    qyParm_headerView.backgroundColor = [UIColor clearColor];
    return qyParm_headerView;
}


- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[section];
    return sectionModels.footHeight;
}

- (UIView *)tableView:(UITableView *)tableView viewForfooterInSection:(NSInteger)section {
    QYCLA_SectionModel *sectionModels = self.dataSourceArray[section];
    UIView *qyParm_footerView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, tableView.bounds.size.width, sectionModels.footHeight)] ;
    qyParm_footerView.backgroundColor = [UIColor clearColor];
    return qyParm_footerView;
}

- (NSMutableArray *)dataSourceArray {
    
    if (!_dataSourceArray) {
        _dataSourceArray = [NSMutableArray array];
    }
    
    return _dataSourceArray;
    
}

- (void)dealloc {
    kLog(@"---%@销毁了",self);
    [[NSNotificationCenter defaultCenter]removeObserver:self];
}


@end
