
#import "QYCLA_ImagePickerController.h"
#import "QYCLA_SettingBaseCell.h"
#import "QYCLA_SectionModel.h"
#import "QYCLA_IconBaseCell.h"
#import "QYCLA_SwitchBaseCell.h"
#import "QYCLA_AvatarBaseCell.h"
#import "QYCLA_StatusBaseCell.h"
#import "QYCLA_VoiceSignatureCell.h"
#import "QYCLA_AlbumCell.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_SettingBaseController : QYCLA_ImagePickerController <UITableViewDelegate, UITableViewDataSource>

@property (nonatomic, weak) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *dataSourceArray;

- (void)qyFunc_setUpView;
- (void)qyFunc_setUpItems;
@end

NS_ASSUME_NONNULL_END
