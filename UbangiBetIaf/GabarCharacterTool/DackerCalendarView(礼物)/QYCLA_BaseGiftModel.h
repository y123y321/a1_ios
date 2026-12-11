



#import <Foundation/Foundation.h>
#import "QYCLA_BaseGiftDetailModel.h"
NS_ASSUME_NONNULL_BEGIN

@class QYCLA_BaseGiftDetailModel;
@interface QYCLA_BaseGiftModel : NSObject
@property (nonatomic, assign) BOOL needBackDelete;
@property (nonatomic, assign) int rowCount;
@property (nonatomic, assign) int itemCountPerRow;
@property (nonatomic, assign) int groupIndex;
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *category_name;
@property (nonatomic, copy) NSString *category_id;
@property (nonatomic, strong) NSArray <QYCLA_BaseGiftDetailModel *> *items;
@end



NS_ASSUME_NONNULL_END
