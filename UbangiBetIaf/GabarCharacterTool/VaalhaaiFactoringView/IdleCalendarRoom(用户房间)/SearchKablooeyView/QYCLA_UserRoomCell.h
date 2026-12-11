
#import <UIKit/UIKit.h>
#import "QYCLA_UserRoomLayout.h"
NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_UserRoomCell : UITableViewCell
+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;

+ (instancetype)qyFunc_cellWithTableView2:(UITableView *)tableView;


- (void)qyFunc_setCellDataWithLayout:(QYCLA_UserRoomLayout *)layout;

- (void)qyFunc_serarchStr:(NSString *)searchStr;


- (void)qyFunc_serarchStr:(NSString *)searchStr;


- (void)roomSetDatamodel:(NSString *)room_cover :(NSString *)roomName :(NSString *)roomNum;

@end

NS_ASSUME_NONNULL_END
