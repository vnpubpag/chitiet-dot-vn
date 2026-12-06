<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <div class="header_div">			
            <table class="ttinnnt_table">						
                <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK"/>
                </div>
            </td>						
        </tr>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
       
                </tr>
                
            </table>
            <br/>
            <table class="ttinnnt_table">
                <tr>
                    <td colspan="3">
                        <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[05] Mã số thuế: </b>
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                    </td>
                    <td colspan="2">
                        <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                    </td>
                    <td>
                        <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                    </td>
                    <td>
                        <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                    </td>
                </tr>
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: 
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: 
                        </td>
                        <td>
                            <b>[18]</b> Fax: 
                        </td>
                        <td>
                            <b>[19]</b> E-mail: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  
                        </td>
                        <td colspan="2"> Ngày: 
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                        </td>
                        <td>
                            <b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                        </td>
                        <td>
                            <b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                        </td>
                        <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
                    </tr>
		
									
                </xsl:if>
            </table>
        </div>
			
        <div class="giahan_div">	
            <xsl:if test="$ttkthue/TKhaiThue/giaHan">				
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = 'true' ">
                    <table class="tb_header">
                        <tr>
                            <td>[X]Gia hạn
                            </td>
                        </tr>
                        <tr>
                            <td>Trường hợp được gia hạn: <xsl:value-of select="$tkchinh/lyDoGiaHan"/>
                            </td>
                        </tr>
                    </table>
                </xsl:if>
                <xsl:if test="$ttkthue/TKhaiThue/giaHan = '' ">
                    <table class="tb_header">
                        <tr>
                            <td>[]Gia hạn
                            </td>
                        </tr>							
                    </table>
                </xsl:if>
            </xsl:if>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>   
   
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư  số 156/2013/TT-BTC ngày 06/11/2013 của Bộ Tài chính'"/>		
		 <xsl:call-template name="tkhaiHeader">
		<xsl:with-param name="mauTKhai" select="'01/TTĐB'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
	    <div class="content">
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam </i></div>
						<table class="tkhai_table">
		     				<tr>
								<td class="align-c"><b>STT</b></td>
								<td class="align-c"><b>Tên hàng hóa, dịch vụ</b></td>
								<td class="align-c"><b>Đơn vị tính</b></td>
								<td class="align-c"><b>Sản lượng tiêu thụ</b></td>
								<td class="align-c"><b>Doanh số bán (chưa có thuế GTGT)</b></td>
								<td class="align-c"><b>Giá tính thuế TTĐB</b></td>
								<td class="align-c"><b>Thuế suất (%)</b></td>
								<td class="align-c"><b>Thuế TTĐB được khấu trừ</b></td>
								<td class="align-c"><b>Thuế TTĐB phải nộp</b></td>
							</tr>
							<tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c">(8)</td>
								<td class="align-c">(9) = (6) x (7) - (8)</td>
							</tr>
							<tr>
								<td class="align-c"><b>I</b></td>
								<td class="align-l"><b>Hàng hoá chịu thuế TTĐB</b></td>
								<td/>
								<td/>
						 	    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/HangHoaChiuThueTTDB/tongDongIcot5)"/></b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/HangHoaChiuThueTTDB/tongDongIcot6)"/></b></td>
							    <td/>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/HangHoaChiuThueTTDB/tongDongIcot8)"/></b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/HangHoaChiuThueTTDB/tongDongIcot9)"/></b></td>																											
							</tr>
		             	<xsl:for-each select="$tkchinh/BangChiTietThueTTDB/HangHoaChiuThueTTDB/ChiTietHangHoaChiuThueTTDB/NDungTKhaiTTDB">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ct3"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
							</tr>		
 						</xsl:for-each>		
							<tr>
							   <td class="align-c"><b>II</b></td>
							   <td class="align-l"><b>Dịch vụ chịu thuế TTĐB</b></td>
							   <td/>
							   <td/>
			                   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/DVuChiuThueTNDB/tongDongIICot5)"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/DVuChiuThueTNDB/tongDongIICot6)"/></b></td>
							   <td/>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/DVuChiuThueTNDB/tongDongIICot8)"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/DVuChiuThueTNDB/tongDongIICot9)"/></b></td>
							</tr>	
						<xsl:for-each select="$tkchinh/BangChiTietThueTTDB/DVuChiuThueTNDB/ChiTietDVuChiuThueTTDB/NDungTKhaiTTDB">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ct3"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
						</tr>
						</xsl:for-each>
							<tr>
							  <td class="align-c"><b>III</b></td>
							  <td class="align-l"><b>Hàng hóa thuộc trường hợp không phải chịu thuế TTĐB</b></td>
							  <td/>
							  <td/>
							  <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/HHoaKhongChiuThueTNDB/tongDongIIICot5)"/></b></td>
							  <td/>
							  <td/>
							  <td/>
							  <td/>
							</tr>
							 <tr>
            				    <td class="align-c">A</td>
							    <td class="align-l">Hàng hóa xuất khẩu</td>
							    <td/>
							    <td/>
							    <td/>
							    <td/>
							    <td/>
							    <td/>
							    <td/>
							 </tr>
							<xsl:for-each select="$tkchinh/BangChiTietThueTTDB/HHoaKhongChiuThueTNDB/HHXuatKhau/NDungHHoaKhongThue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ct3"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							</tr>
							</xsl:for-each>
							<tr>
							<td class="align-c">B</td>
							<td class="align-l">Hàng hóa bán để xuất khẩu</td>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							<td/>
							</tr>
							<xsl:for-each select="$tkchinh/BangChiTietThueTTDB/HHoaKhongChiuThueTNDB/HHBanDeXuatKhau/NDungHHoaKhongThue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ct3"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							</tr>
							</xsl:for-each>
							<tr>
							 <td class="align-c">C</td>
							 <td class="align-l">Hàng hóa gia công để xuất khẩu</td>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							</tr>
							<xsl:for-each select="$tkchinh/BangChiTietThueTTDB/HHoaKhongChiuThueTNDB/HHGiaCongXuatKhau/NDungHHoaKhongThue">
						<xsl:variable name="currentRows" select="position()"/>
						<tr>
						     <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							 <td class="align-l"><xsl:value-of select="ct2"/></td>
							 <td class="align-c"><xsl:value-of select="ct3"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct4)"/></td>
							 <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
							 <td/>
							 <td/>
							 <td/>
							 <td/>
							</tr>
							</xsl:for-each>
							<tr>
								<td/>
								<td class="align-c"><b>Tổng cộng:</b></td>
								<td/>
								<td/>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/tongDSoBanChuaThue)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/tongGiaThue)"/></b></td>
								<td/>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/tongThueKTru)"/></b></td>
								<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/BangChiTietThueTTDB/tongThuePNop)"/></b></td>
							</tr>
          	    </table>
	<div class="ghichu">	          	    
          	    <div><i>(TTĐB: tiêu thụ đặc biệt; GTGT: giá trị gia tăng)</i></div>
  	</div>         	    
          	</div>	
		</div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>			
	<xsl:call-template name="tkhaiFooter"/>
	<br/>
		<div class="align-l">
		   <b><i><u>Hộ trợ hạch toán MLNSNN</u></i></b>
		   <br/>
		    Hạch toán chỉ tiêu [09] vào  tiểu mục <xsl:value-of select="$tkchinh/tieuMucHachToan"/>
		</div>	
<div id="sigDiv"/>
</td>
</tr>
</table>
   </xsl:template>		
</xsl:stylesheet>