//
//  QYCLA_APPCollectInfoDetailVC.h
//  QYPUCT
//
//  Created by wqw on 2022/5/7.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN


@interface QYCLA_APPCollectInfoModel : NSObject
@property (nonatomic , copy) NSString              * collect_info_title;
@property (nonatomic , copy) NSString              * collect_info_id;
@end

@interface QYCLA_APPCollectInfoDetail2Model : NSObject

@property (nonatomic , copy) NSString              * collect_info_scene_remark;
@property (nonatomic , assign) NSInteger              collect_info_times;
@end

@interface QYCLA_APPCollectInfoDetailModel : NSObject
@property (nonatomic , copy) NSArray<QYCLA_APPCollectInfoDetail2Model *>              * collect_info_scene;
@property (nonatomic , copy) NSString              * collect_info_title;
@property (nonatomic , copy) NSString              * collect_info_purpose;
@property (nonatomic , copy) NSString              * collect_info_id;

@property(nonatomic, assign) BOOL isZk;
@end


@interface QYCLA_APPCollectInfoDetailVC : UIViewController

@property(nonatomic, copy) NSString *collUrl;

@property(nonatomic, copy) NSString *collID;
@property(nonatomic, strong) NSArray *timeArray;

@end

NS_ASSUME_NONNULL_END
