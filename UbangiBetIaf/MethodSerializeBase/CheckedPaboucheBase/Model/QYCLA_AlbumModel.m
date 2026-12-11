



#import "QYCLA_AlbumModel.h"
#import "QYCLA_EditAlbumModel.h"

@implementation QYCLA_AlbumModel


- (void)setAlnumArray:(NSArray<QYCLA_EditAlbumModel *> *)alnumArray{
    _alnumArray = alnumArray;
    NSMutableArray *arr1 = [NSMutableArray arrayWithArray:alnumArray];
    
    QYCLA_EditAlbumModel *model23 = [QYCLA_EditAlbumModel new];
    model23.user_image_url = kHMD("img_add_new");

    [arr1 insertObject:model23 atIndex:0];
    
    _alnumArray = arr1;
}

@end
