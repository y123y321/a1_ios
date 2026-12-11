
#import "QYCLA_NBLSortOperationInfo.h"

@implementation QYCLA_NBLSortOperationInfo

- (instancetype)initWithSortCategory:(NBLSortCategory)qyParm_sortCategory qyParm_sortOrder:(NBLSortOrder)qyParm_sortOrder
{
    self = [super init];
    if (self) {
        
        _qyParm_sortCategory = qyParm_sortCategory;
        _qyParm_sortOrder = qyParm_sortOrder;
        
        switch (qyParm_sortCategory) {
            case kNBLSortCategoryFileName:
            {
                if (qyParm_sortOrder == kNBLSortOrderUp) {
                    _name = kHMD("Name ↑");

                } else if (qyParm_sortOrder == kNBLSortOrderDown) {
                    _name = kHMD("Name ↓");

                } else if (qyParm_sortOrder == kNBLSortNoOrder) {
                    _name = kHMD("Name  ");

                }
            }
                break;
                
            case kNBLSortCategoryFileSize:
            {
                if (qyParm_sortOrder == kNBLSortOrderUp) {
                    _name = kHMD("Size ↑");

                } else if (qyParm_sortOrder == kNBLSortOrderDown) {
                    _name = kHMD("Size ↓");

                } else if (qyParm_sortOrder == kNBLSortNoOrder) {
                    _name = kHMD("Size  ");

                }
            }
                
                break;
                
            case kNBLSortCategoryFileType:
            {
                if (qyParm_sortOrder == kNBLSortOrderUp) {
                    _name = kHMD("Type ↑");

                } else if (qyParm_sortOrder == kNBLSortOrderDown) {
                    _name = kHMD("Type ↓");

                } else if (qyParm_sortOrder == kNBLSortNoOrder) {
                    _name = kHMD("Type  ");

                }
            }
                
                break;
                
            case kNBLSortCategoryModifyDate:
            {
                if (qyParm_sortOrder == kNBLSortOrderUp) {
                    _name = kHMD("Modify Date ↑");

                } else if (qyParm_sortOrder == kNBLSortOrderDown) {
                    _name = kHMD("Modify Date ↓");

                } else if (qyParm_sortOrder == kNBLSortNoOrder) {
                    _name = kHMD("Modify Date  ");

                }
            }
                
                break;
                
            case kNBLSortCategoryNone:
            {
                _name = kHMD("No Sort");

            
            }
                break;
                
            default:
                break;
        }
    }

    return self;
}

@end
