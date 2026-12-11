


#import <UIKit/UIKit.h>



@interface QYCLA_CZHAddressPickerView : UIView




+ (instancetype)provincePickerViewWithProvinceBlock:(void(^)(NSString *province))qyParm_provinceBlock;




+ (instancetype)cityPickerViewWithCityBlock:(void(^)(NSString *province, NSString *city))qyParm_cityBlock;




+ (instancetype)areaPickerViewWithAreaBlock:(void(^)(NSString *province, NSString *city, NSString *qyParm_area))qyParm_areaBlock;




+ (instancetype)provincePickerViewWithProvince:(NSString *)province qyParm_provinceBlock:(void(^)(NSString *province))qyParm_provinceBlock;




+ (instancetype)cityPickerViewWithProvince:(NSString *)province city:(NSString *)city qyParm_cityBlock:(void(^)(NSString *province, NSString *city))qyParm_cityBlock;




+ (instancetype)areaPickerViewWithProvince:(NSString *)province city:(NSString *)city qyParm_area:(NSString *)qyParm_area qyParm_areaBlock:(void(^)(NSString *province, NSString *city, NSString *qyParm_area))qyParm_areaBlock;


@end
