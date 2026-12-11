//
//  QYCLA_RoomBaseScrollView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/23.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_RoomBaseScrollView.h"
//#import "QYCLA_RoomBaseScrollView+Touch.h"

@implementation QYCLA_RoomBaseScrollView


- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    if ( !self.dragging )
    {
        [[self nextResponder] touchesBegan:touches withEvent:event];
    }
    [super touchesBegan:touches withEvent:event];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    if ( !self.dragging )
    {
    [[self nextResponder] touchesEnded:touches withEvent:event];
    }
    [super touchesEnded:touches withEvent:event];
}
-(void)touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event
{
    if(!self.isDragging)
    {
        [[self nextResponder] touchesMoved:touches withEvent:event];
    }
    [super touchesMoved:touches withEvent:event];
}


@end
