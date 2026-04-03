package customer.sample_proj.handlers;

import java.math.BigDecimal;
import java.util.stream.Stream;
import org.springframework.stereotype.Component;

import com.sap.cds.services.cds.CqnService;
import com.sap.cds.services.draft.DraftService;
import com.sap.cds.services.handler.EventHandler;
import com.sap.cds.services.handler.annotations.Before;
import com.sap.cds.services.handler.annotations.ServiceName;
import com.sap.cds.services.messages.Messages;
import com.sap.cds.services.EventContext;

import cds.gen.employeeservice.EmployeeService_;
import cds.gen.employeeservice.Employees;

@Component
@ServiceName(EmployeeService_.CDS_NAME)
class EmployeeHandler implements EventHandler {

    private final Messages messages;

    EmployeeHandler(Messages messages) {
        this.messages = messages;
    }

    @Before(event = {
        CqnService.EVENT_CREATE, 
        CqnService.EVENT_UPDATE, 
        DraftService.EVENT_DRAFT_PREPARE 
    })
    public void validateEmployeeData(EventContext context, Stream<Employees> employees) {
        
        if (employees == null) return; 

        employees.forEach(emp -> {
            BigDecimal salary = emp.getSalary();

            if (salary == null || salary.compareTo(BigDecimal.ZERO) <= 0) {
                
                // FIX: We use a simplified target. 
                // Fiori often fails to show text if the target path is too complex 
                // during a Draft Prepare action.
                messages.error("Salary must be greater than zero.")
                        .target("salary"); 
            }
        });

        // This is what pushes the error into the 'Message Details' popover
        messages.throwIfError();
    }
}