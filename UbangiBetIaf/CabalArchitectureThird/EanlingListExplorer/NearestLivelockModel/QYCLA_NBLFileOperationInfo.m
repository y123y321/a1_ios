
#import "QYCLA_NBLFileOperationInfo.h"

@implementation QYCLA_NBLFileOperationInfo

- (void)setQyParm_operationType:(NBLFileOperationType)qyParm_operationType
{
    _qyParm_operationType = qyParm_operationType;

    switch (qyParm_operationType) {
        case kNBLFileOperationTypeShowList:
            _qyParm_operationIcon = [UIImage imageNamed:kHMD("icon.bundle/list")];

            _qyParm_operationName = kHMD("List");

            break;
            
        case kNBLFileOperationTypeShowGallery:
            _qyParm_operationIcon = [UIImage imageNamed:kHMD("icon.bundle/gallery")];

            _qyParm_operationName = kHMD("Gallery");

            break;
        
        case kNBLFileOperationTypeEdit:
            _qyParm_operationIcon = [UIImage imageNamed:kHMD("icon.bundle/edit")];

            _qyParm_operationName = kHMD("Edit");

            break;
            
        case kNBLFileOperationTypeSort:
            _qyParm_operationIcon = [UIImage imageNamed:kHMD("icon.bundle/sort")];

            _qyParm_operationName = kHMD("Sort");

            break;
            
        default:
            break;
    }
}

@end
