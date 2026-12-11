



#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface YZESetRoomBackgroundModel : NSObject

@property (nonatomic, assign) BOOL isDefault;
@property (nonatomic, assign) BOOL isSelect;
@property (nonatomic, copy) NSString *imageName;
@property (nonatomic, copy) NSString *type;


@end

@interface YZESetRoomBackgroundBaseModel : NSObject
@property (nonatomic, strong) NSArray <YZESetRoomBackgroundModel *>*normalArray;
@property (nonatomic, strong) NSArray <YZESetRoomBackgroundModel *>*musicArray;
@property (nonatomic, strong) NSArray <YZESetRoomBackgroundModel *>*radioArray;
@property (nonatomic, strong) NSArray <YZESetRoomBackgroundModel *>*friendArray;
@property (nonatomic, strong) NSArray <YZESetRoomBackgroundModel *>*battleArray;
@end


@interface QYCLA_GlobalSingletonModel : NSObject

@property (nonatomic, strong) YZESetRoomBackgroundBaseModel *backgroundBaseModel;

singtonInterface

@end

NS_ASSUME_NONNULL_END
