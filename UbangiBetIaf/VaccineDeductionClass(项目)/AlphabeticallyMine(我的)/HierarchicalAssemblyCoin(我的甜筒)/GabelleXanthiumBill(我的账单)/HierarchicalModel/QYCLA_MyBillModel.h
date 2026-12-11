



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZEMyBillLogDetailModel : NSObject

@property (nonatomic, copy) NSString *title;
@property (nonatomic, copy) NSString *target_type;
@property (nonatomic, copy) NSString *target_param;

@end

@interface QYCLA_MyBillModel : NSObject

@property (nonatomic, copy) NSString *coin;
@property (nonatomic, copy) NSString *category_name;
@property (nonatomic, copy) NSString *create_time;

@property (nonatomic, copy) NSString *log_id;

@property (nonatomic, copy) NSString *show_detail_flg;
@property (nonatomic, assign) BOOL showBtnSelected;
@property (nonatomic, strong) NSArray<YZEMyBillLogDetailModel *> *detailArray;

@end

NS_ASSUME_NONNULL_END
