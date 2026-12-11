
#import <UIKit/UIKit.h>

typedef NS_ENUM(NSInteger, BillCellTargetType) {
    BillCellTargetToRoom,
    BillCellTargetToProfile,
    BillCellTargetToTechnician_order
};

@protocol YZEMyBillCellDelegate <NSObject>

- (void)qyFunc_myBillCellDidPushWithType:(BillCellTargetType)type withParmId:(NSString *)pramId;

@end


NS_ASSUME_NONNULL_BEGIN

@class QYCLA_MyBillModel;
@interface QYCLA_MyBillCell : UITableViewCell

@property (nonatomic, weak) id<YZEMyBillCellDelegate> delegate;

+ (instancetype)qyFunc_cellWithTableView:(UITableView *)tableView;
- (void)qyFunc_setCellDataWithModel:(QYCLA_MyBillModel *)model :(BOOL)qyParm_isTechnician;
@end

NS_ASSUME_NONNULL_END
