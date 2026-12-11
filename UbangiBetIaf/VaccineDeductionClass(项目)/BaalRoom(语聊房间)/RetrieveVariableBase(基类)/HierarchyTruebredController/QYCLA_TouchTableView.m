//
//  QYCLA_TouchTableView.m
//  QYPUCT
//
//  Created by wqw on 2022/5/23.
//  Copyright © 2022 xuegao. All rights reserved.
//

#import "QYCLA_TouchTableView.h"

@implementation QYCLA_TouchTableView



- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    [super touchesBegan:touches withEvent:event];
    if ( !self.dragging )
    {
        [[self nextResponder] touchesBegan:touches withEvent:event];
    }
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    [super touchesEnded:touches withEvent:event];
    if ( !self.dragging )
    {
    [[self nextResponder] touchesEnded:touches withEvent:event];
    }
}
-(void)touchesMoved:(NSSet *)touches withEvent:(UIEvent *)event
{
    [super touchesMoved:touches withEvent:event];
    if(!self.isDragging)
    {
        [[self nextResponder] touchesMoved:touches withEvent:event];
    }
}


@end
