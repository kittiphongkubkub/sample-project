using ProductApi.Data;
using ProductApi.Models;
using Microsoft.EntityFrameworkCore;

namespace ProductApi.Services
{
    public class AppuserDbService
    {
        private readonly AppDbContext _context;

        public AppuserDbService(AppDbContext context)
        {
            _context = context;
        }

        public IEnumerable<Appuser> GetAll()
        {
            return _context.Appusers.ToList();
        }

        public Appuser? GetById(int id)
        {
            return _context.Appusers.Find(id);
        }

        public Appuser Create(Appuser user)
        {
            _context.Appusers.Add(user);
            _context.SaveChanges();

            return user;
        }

        public bool Update(int id, Appuser user)
        {
            var existingUser = _context.Appusers.Find(id);

            if (existingUser == null)
                return false;

            existingUser.Username = user.Username;
            existingUser.Password = user.Password;
            existingUser.Name = user.Name;
            existingUser.Role = user.Role;

            _context.SaveChanges();

            return true;
        }

        public bool Delete(int id)
        {
            var user = _context.Appusers.Find(id);

            if (user == null)
                return false;

            _context.Appusers.Remove(user);
            _context.SaveChanges();

            return true;
        }
    }
}