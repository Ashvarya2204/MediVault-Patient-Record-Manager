/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package dto;

public class LoginDTO 
{
    private String loginas,loginwith,loginvalue,password,Doctorname,Doctormail,RegistrationID,Patientname,Patientmail;

    public String getPatientmail() {
        return Patientmail;
    }

    public void setPatientmail(String Patientmail) {
        this.Patientmail = Patientmail;
    }

    public String getDoctormail() {
        return Doctormail;
    }

    public void setDoctormail(String Doctormail) {
        this.Doctormail = Doctormail;
    }

    public String getLoginas() {
        return loginas;
    }

    public void setLoginas(String loginas) {
        this.loginas = loginas;
    }

    public String getLoginwith() {
        return loginwith;
    }

    public void setLoginwith(String loginwith) {
        this.loginwith = loginwith;
    }

    public String getLoginvalue() {
        return loginvalue;
    }

    public void setLoginvalue(String loginvalue) {
        this.loginvalue = loginvalue;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getDoctorname() {
        return Doctorname;
    }

    public void setDoctorname(String Doctorname) {
        this.Doctorname = Doctorname;
    }

    public String getRegistrationID() {
        return RegistrationID;
    }

    public void setRegistrationID(String RegistrationID) {
        this.RegistrationID = RegistrationID;
    }

    

    public String getPatientname() {
        return Patientname;
    }

    public void setPatientname(String Patientname) {
        this.Patientname = Patientname;
    }

   
}
