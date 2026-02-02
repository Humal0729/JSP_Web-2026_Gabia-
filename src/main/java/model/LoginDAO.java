package model;

import java.io.Serializable;

public class LoginDAO implements Serializable {
    private static final long serialVersionUID = 1L;
    private String userid;
    private String userpw;

    //DB로 부터 가져온 아이디 비번이 있다고 가정
	final String _userid="myuser";
	final String _userpw="12345";

    //로그인 시 아이디가 회원의 아이디인지 -> 비번 일치
    public boolean checkUser() {
        if(userid.isEmpty() || userpw.isEmpty()) {
            System.out.println("전부 입력하십시오");
            return false;
        }
        if(userid.equals(_userid) && userpw.equals(_userpw)) {
            return true;
        } else {
            System.out.println("아이디 혹은 비밀번호 불일치");
            return false;
        }
    }
    
    public String getUserid() {
        return userid;
    }
    public void setUserid(String userid) {
        this.userid = userid;
    }
    public String getUserpw() {
        return userpw;
    }
    public void setUserpw(String userpw) {
        this.userpw = userpw;
    }
    
}
