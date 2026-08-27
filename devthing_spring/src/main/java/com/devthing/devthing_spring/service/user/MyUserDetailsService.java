package com.devthing.devthing_spring.service.user;

import com.devthing.devthing_spring.model.user.UserPrincipal;
import com.devthing.devthing_spring.model.user.Users;
import com.devthing.devthing_spring.repo.user.UserRepo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

@Service
public class MyUserDetailsService implements UserDetailsService {

    @Autowired
    private UserRepo repo;

    @Override
    public UserDetails loadUserByUsername(String email) throws UsernameNotFoundException {

        Users user = repo.getByEmail(email)
                .orElseThrow(() ->
                        new UsernameNotFoundException("User not found"));

        if(user == null){
            System.out.println("User not found");
            throw new UsernameNotFoundException("User not found");
        }

        return new UserPrincipal(user);
    }
}
