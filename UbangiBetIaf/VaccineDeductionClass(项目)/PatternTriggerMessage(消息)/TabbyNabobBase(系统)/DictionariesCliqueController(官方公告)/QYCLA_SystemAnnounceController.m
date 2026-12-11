
#import "QYCLA_SystemAnnounceController.h"
#import "QYCLA_XZSystemAnnounceCell.h"
#import "UIViewController+Extension.h"

@interface QYCLA_SystemAnnounceController ()<UITableViewDataSource>

@end

@implementation QYCLA_SystemAnnounceController
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message_icecream_announcement");

}

- (NSString *)qyFunc_requestPath {
    return kHMD("user/message/systemNotification");

}

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.tableView.backgroundColor = kBackgroundColor;
    [self qyFunc_addObesever];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(0);
        make.left.right.bottom.equalTo(self.view);
    }];
    
  
}

- (void)qyFunc_addObesever {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_systemAnnounce:) name:qyParm_MCOSystemAnnounceNotification object:nil];
    
    [self.tableView registerClass:[QYCLA_XZSystemAnnounceCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZSystemAnnounceCell")];


}

- (void)qyFunc_systemAnnounce:(NSNotification *)noti {
    
    NSDictionary *data = noti.object;
    
    QYCLA_SystemBaseModel *model = [QYCLA_SystemBaseModel qyFunc_modelWithJson:data];
    
    QYCLA_SystemBaseLayout *layout = [[QYCLA_SystemBaseLayout alloc] init];
    
    [layout qyFunc_layoutWithModel:model];
    
    [self.tableView beginUpdates];
    
    [self.dataSourceArray insertObject:layout atIndex:0];
    
    [self.tableView insertRowAtIndexPath:[NSIndexPath indexPathForRow:0 inSection:0] withRowAnimation:UITableViewRowAnimationFade];
    
    [self.tableView endUpdates];
    
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_XZSystemAnnounceCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZSystemAnnounceCell")];


    [cell qyFunc_setCellDataWithLayout:self.dataSourceArray[indexPath.row]];
    cell.qyParm_upDateHeghit = ^(QYCLA_SystemBaseLayout * _Nonnull layout) {
        [tableView reloadRowAtIndexPath:indexPath withRowAnimation:(UITableViewRowAnimationNone)];
    };
    return cell;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSourceArray.count;
}


- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    return layout.cellNewH <= 0 ? 0.1 : layout.cellNewH;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    QYCLA_SystemBaseModel *qyParm_baseModel = layout.qyParm_baseModel;
    
   
    [self qyFunc_gotoTargetWithTargetType:qyParm_baseModel.baseType targetUrl:qyParm_baseModel.target_url targetID:qyParm_baseModel.target_id shareFlg:@"" webCategory:nil];





}


@end
