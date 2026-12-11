



#import <Foundation/Foundation.h>
#import "QYCLA_MyBillModel.h"

typedef NS_ENUM(NSInteger, YZEMyGiftEarningType) {
    YZEMyGiftEarningOther,
    YZEMyGiftEarningWithdraw,
    YZEMyGiftEarningRoom,
    YZEMyGiftEarningPrivate,
    YZEMyGiftEarningDynamic,
    YZEMyGiftEarningExchange,
    YZEMyGiftEarningReturn,
    YZEMyGiftEarningSupplement,
    YZEMyGiftEarningRadioStation,
    YZEMyGiftEarningSkillOrder
};


NS_ASSUME_NONNULL_BEGIN

@interface QYCLA_MyGiftEarningModel : NSObject

@property (nonatomic, assign) YZEMyGiftEarningType category_id;
@property (nonatomic, copy) NSString *dot;
@property (nonatomic, copy) NSString *category_name;
@property (nonatomic, copy) NSString *create_time;

@property (nonatomic, copy) NSString *order_status;


@property (nonatomic, copy) NSString *log_id;

@property (nonatomic, copy) NSString *show_detail_flg;
@property (nonatomic, assign) BOOL showBtnSelected;
@property (nonatomic, strong) NSArray<YZEMyBillLogDetailModel *> *detailArray;

@end



@interface QYCLA_MyGiftEarningTixianModel : NSObject
@property (nonatomic, assign) NSInteger action_org_id;
@property (nonatomic, assign) NSInteger check_time;
@property (nonatomic, assign) NSInteger create_time;

@property (nonatomic, copy) NSString *account_category;
@property (nonatomic, copy) NSString *account_category_name;
@property (nonatomic, copy) NSString *category;
@property (nonatomic, copy) NSString *consume;
@property (nonatomic, copy) NSString *create_date;
@property (nonatomic, copy) NSString *detail;
@property (nonatomic, copy) NSString *money;
@property (nonatomic, copy) NSString *remark;
@property (nonatomic, copy) NSString *service_charge;
@property (nonatomic, copy) NSString *status;
@property (nonatomic, copy) NSString *user_realname;
@property (nonatomic, copy) NSString *user_withdraw_account;
@property (nonatomic, copy) NSString *user_withdraw_log_status;

@end


NS_ASSUME_NONNULL_END
