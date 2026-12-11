
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@class Organization_user_list;
@interface QYCLA_GuildMemberCell : UITableViewCell

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

@property (nonatomic, weak) UILabel *qyParm_mainLabel;

@property(nonatomic, assign) BOOL isEdit;
@property(nonatomic, assign) BOOL enableManage;
- (void)cellsetDataModel:(Organization_user_list *)model;
@property(nonatomic, copy) void (^deleteMember)(void);

@property(nonatomic, copy) void (^setMemberMgr)(void);

@property(nonatomic, copy) void (^clickManage)(void);

@property(nonatomic, copy) void (^clickAgree)(BOOL isAgree);


@end

NS_ASSUME_NONNULL_END
