
#import <Foundation/Foundation.h>

typedef NS_ENUM(NSInteger, NBLSortCategory) {
    kNBLSortCategoryFileName,
    kNBLSortCategoryFileSize,
    kNBLSortCategoryFileType,
    kNBLSortCategoryModifyDate,
    kNBLSortCategoryNone,
};

typedef NS_ENUM(NSInteger, NBLSortOrder) {
    kNBLSortOrderUp,
    kNBLSortOrderDown,
    kNBLSortNoOrder,
};


@interface QYCLA_NBLSortOperationInfo : NSObject

@property (nonatomic, readonly) NSString *name;
@property (nonatomic, readonly) NBLSortCategory qyParm_sortCategory;
@property (nonatomic, readonly) NBLSortOrder qyParm_sortOrder;

- (instancetype)initWithSortCategory:(NBLSortCategory)qyParm_sortCategory qyParm_sortOrder:(NBLSortOrder)qyParm_sortOrder;

@end
