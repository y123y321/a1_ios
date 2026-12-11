
#import "QYCLA_SystemMessageController.h"
#import "UIViewController+Extension.h"
#import "QYCLA_SystemBaseCell.h"
#import "QYCLA_XZSytemFistCell.h"
#import "QYCLA_SystemBaseModel.h"

@interface QYCLA_SystemMessageController ()

@end

@implementation QYCLA_SystemMessageController
- (NSString *)voicepp_pointUpLoadPage_id {
    return kHMD("message_system_informs");

}

- (NSString *)qyFunc_requestPath {
    return kHMD("user/message/system");

}

- (UIView *)listView{
    return self.view;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self qyFunc_addObesever];
    
    [self.tableView registerClass:[QYCLA_XZSytemFistCell class] forCellReuseIdentifier:kHMD("FIVEFIVECLAS_XZSytemFistCell")];

    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(0);
        make.left.right.bottom.equalTo(self.view);
    }];
}

- (void)qyFunc_addObesever {
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(qyFunc_systemMessage:) name:qyParm_MCOSystemMessageNotification object:nil];
    
}

- (void)qyFunc_systemMessage:(NSNotification *)noti {
    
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
    
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    
    if (layout.qyParm_baseModel.jsonArr.count > 0) {
        QYCLA_XZSytemFistCell *cell = [tableView dequeueReusableCellWithIdentifier:kHMD("FIVEFIVECLAS_XZSytemFistCell")];


        [cell qyFunc_setCellDataWithLayout:layout];
        MJWeakSelf;
        cell.qyParm_callBack = ^(XZSystemModel * _Nonnull model) {
            [weakSelf qyFunc_gotoTargetWithTargetType:model.baseType targetUrl:model.show_target_info targetID:@"" shareFlg:@"" webCategory:nil];




        };
        return cell;
        
    } else {
        QYCLA_SystemBaseCell *cell = [QYCLA_SystemBaseCell qyFunc_cellWithTableView:tableView];
        [cell qyFunc_setCellDataWithLayout:layout];
        return cell;
    }
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    QYCLA_SystemBaseLayout *layout = self.dataSourceArray[indexPath.row];
    
    QYCLA_SystemBaseModel *qyParm_baseModel = layout.qyParm_baseModel;
    if (qyParm_baseModel.baseType == YZEAppTargetTechnician) {
        NSArray *arr = [NSArray yy_modelArrayWithClass:[YZESystemMessageExtraModel class] json:qyParm_baseModel.user_system_message_extra];
        if (arr.count > 0) {
            NSString *str = @"";


            for (YZESystemMessageExtraModel *model in arr) {
                if (model.text_url.isNotBlank) {
                    str = model.text_url;
                    break;
                }
            }
            [self qyFunc_gotoTargetWithTargetType:YZEAppTargetWeb targetUrl:str targetID:qyParm_baseModel.target_id shareFlg:@"" webCategory:nil];


        }
        return;
    }
    [self qyFunc_gotoTargetWithTargetType:qyParm_baseModel.baseType targetUrl:qyParm_baseModel.target_url targetID:qyParm_baseModel.target_id shareFlg:@"" webCategory:nil];




    
}

@end
