
#import "QYCLA_NBLEditInfo.h"

@implementation QYCLA_NBLEditInfo

- (void)setQyParm_editType:(NBLEditType)qyParm_editType
{
    _qyParm_editType = qyParm_editType;
    
    switch (qyParm_editType) {
        case kNBLEditTypeCopy:
            _qyParm_editIcon = [UIImage imageNamed:kHMD("icon.bundle/copy")];

            _qyParm_editName = kHMD("Copy");

            break;
            
        case kNBLEditTypeCut:
            _qyParm_editIcon = [UIImage imageNamed:kHMD("icon.bundle/cut")];

            _qyParm_editName = kHMD("Cut");

            break;
            
        case kNBLEditTypeRename:
            _qyParm_editIcon = [UIImage imageNamed:kHMD("icon.bundle/rename")];

            _qyParm_editName = kHMD("Rename");

            break;
            
        case kNBLEditTypeDelete:
            _qyParm_editIcon = [UIImage imageNamed:kHMD("icon.bundle/delete")];

            _qyParm_editName = kHMD("Delete");

            break;
            
        default:
            break;
    }
}

@end
