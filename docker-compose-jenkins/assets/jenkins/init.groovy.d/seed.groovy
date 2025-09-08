\
import jenkins.model.*
import org.jenkinsci.plugins.workflow.job.*
import org.jenkinsci.plugins.workflow.cps.CpsFlowDefinition

def instance = Jenkins.instance
def jobName = "compose-demo"

if (instance.getItem(jobName) == null) {
  println("Creating Pipeline job: ${jobName}")
  def job = instance.createProject(WorkflowJob, jobName)
  def scriptFile = new File("/workspace/Jenkinsfile")
  if (scriptFile.exists()) {
    def script = scriptFile.text
    def flow = new CpsFlowDefinition(script, true)
    job.setDefinition(flow)
    job.save()
  } else {
    println("WARNING: /workspace/Jenkinsfile not found at startup.")
  }
} else {
  println("Job ${jobName} already exists.")
}
