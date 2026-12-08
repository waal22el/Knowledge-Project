% TODO Task 6: implement production-job assignment.


% checks which machines are available
available(M) :- machine_state(M,idle).


% checks which production jobs are ready for processing
% the job must be waiting and mjust have a next operation
ready_job(J) :- job_state(J,waiting), next_operation(J,O).


% checks which machines are suitable for a production job
% the job must be ready and fins the operation it needs
% the machine must be idle and capable of performing that operation
suitable(J,M) :- ready_job(J), next_operation(J,O), available(M), capable(M,O).


% choice rule to choose to assign a job to a suitable machine
{ assign(J,M) } :- suitable(J,M).


% not allowed
% one machine per job
:- assign(J,M1), assign(J,M2), M1 != M2.

% one job per machine;
:- assign(J1,M), assign(J2,M), J1 != J2.


% only suitable and available machines may be selected
:- assign(J,M), not suitable(J,M).


% optimize the number or quality of assignments.
#maximize { 1,J,M : assign(J,M) }.


# available machine 
#show available/1.

# ready production jobs
#show ready_job/1.

# suitable job machine pairs
#show suitable/2.

# final assignments 
#show assign/2.
