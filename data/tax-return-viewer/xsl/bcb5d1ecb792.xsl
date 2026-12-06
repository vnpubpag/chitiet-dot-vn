<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        
        <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai_"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK_"/>
                </div>
            </td><td/>					
        </tr>
    </xsl:template><xsl:template name="tkhaiHeader-03TNDN_TT56">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        
	
        <div class="header_div">			
            <table class="tb_header">						
                     <xsl:call-template name="BieuNguDatNuoc">
                    <xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
                    <xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
                    <xsl:with-param name="ttkthue_" select="$ttkthue"/>
                    <xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
                </xsl:call-template>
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
                      <tr>
                    <td class="align-c">
                        <xsl:if test="$tkchinh/doanhNghiepCoQuyMoVuaVaNho = 'true' "> [x] </xsl:if>  <xsl:if test="$tkchinh/doanhNghiepCoQuyMoVuaVaNho = 'false'">[]</xsl:if> <xsl:if test="$tkchinh/doanhNghiepCoQuyMoVuaVaNho = '1'">[x]</xsl:if> <xsl:if test="$tkchinh/doanhNghiepCoQuyMoVuaVaNho = '0'">[]</xsl:if> Doanh nghiệp có quy mô vừa và nhỏ
                    </td>
                </tr>	
                        <tr>
                    <td class="align-c">
                       <xsl:if test="$tkchinh/doanhNghiepCoCSoHToanPThuoc = 'true' ">[x]</xsl:if>  <xsl:if test="$tkchinh/doanhNghiepCoCSoHToanPThuoc = 'false'">[]</xsl:if>			 <xsl:if test="$tkchinh/doanhNghiepCoCSoHToanPThuoc = '1'"> [x]</xsl:if> <xsl:if test="$tkchinh/doanhNghiepCoCSoHToanPThuoc = '0'">[]</xsl:if> Doanh nghiệp có cơ sở sản xuất hạch toán phụ thuộc
                    </td>
                </tr>	
                       <tr>
                    <td class="align-c">
                        <xsl:if test="$tkchinh/doanhNghiepKeKhaiTTinLienKet = 'true' ">[x]</xsl:if>  <xsl:if test="$tkchinh/doanhNghiepKeKhaiTTinLienKet = 'false'">[]</xsl:if>			 <xsl:if test="$tkchinh/doanhNghiepKeKhaiTTinLienKet = '1'"> [x]</xsl:if> <xsl:if test="$tkchinh/doanhNghiepKeKhaiTTinLienKet = '0'">[]</xsl:if> Doanh nghiệp thuộc đối tượng kê khai thông tin giao dịch liên kết
                    </td>
                </tr>	
                    <tr>
                    <td class="align-c"> <b>[04]</b> Ngành nghề có tỷ lệ doanh thu cao nhất: <xsl:value-of select="$tkchinh/ct_04_ten"/></td>
                </tr>	
                    <tr>
                    <td class="align-c"> <b>[05]</b> Tỷ lệ (%): <span class="number"><xsl:value-of select="$tkchinh/ct_05"/></span>%</td>
                </tr>	
                <tr>
                    <td>
                        <br/>
                        <table class="ttinnnt_table">
                            <tr>
                                <td colspan="3">
                                    <b>[06] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td colspan="3">
                                    <b>[07] Mã số thuế: </b>
                                    <xsl:value-of select="$ttkthue/NNT/mst"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[08] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[09]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                                </td>
                                <td colspan="2">
                                    <b>[10]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                                </td>
                            </tr>
                            <tr>
                                <td>
                                    <b>[11] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                                </td>
                                <td>
                                    <b>[12] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                                </td>
                                <td>
                                    <b>[13]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                                </td>
                            </tr>
                            <xsl:if test="$ttkthue/DLyThue">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[14] Tên đại lý thuế (nếu có): </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[15] Mã số thuế: </b>
                                        <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[16]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                                    </td>
                                    <td colspan="2">
                                        <b>[18] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[20]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                                    </td>
                                    <td>
                                        <b>[21]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[22] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                                    </td>
                                    <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                                    </td>
                                </tr>
                            </xsl:if>
                            <xsl:if test="not($ttkthue/DLyThue)">	
                                <tr>
                                    <td colspan="3">
                                        <br/>
                                        <b>[14] Tên đại lý thuế (nếu có): </b>
                                    </td>
                                </tr>
                                <tr>
                                    <td colspan="3">
                                        <b>[15] Mã số thuế: </b>
                                    </td>
                                </tr>
                                <tr colspan="3">
                                    <td>
                                        <b>[16]</b> Địa chỉ: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[17]</b> Quận/Huyện:
                                    </td>
                                    <td colspan="2">
                                        <b>[18] </b>Tỉnh/Thành phố: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[19]</b> Điện thoại: 
                                    </td>
                                    <td>
                                        <b>[20]</b> Fax: 
                                    </td>
                                    <td>
                                        <b>[21]</b> E-mail: 
                                    </td>
                                </tr>
                                <tr>
                                    <td>
                                        <b>[22] </b> Hợp đồng đại lý thuế: Số  
                                    </td>
                                    <td colspan="2"> Ngày: 
                                    </td>
                                </tr>
                            </xsl:if>
                        </table>
                    </td>
                </tr>
            </table>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 151/2014/TT-BTC  ngày 10/10/2014 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-03TNDN_TT56">
		<xsl:with-param name="mauTKhai" select="'03/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
		   <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Số tiền</b></td>
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						 </tr>
						 <tr>
						   <td class="align-c"><b>A</b></td>
						   <td class="align-l"><b>Kết  quả  kinh doanh ghi nhận theo báo cáo tài chính </b></td>
						   <td class="align-c"><b>A</b></td>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Tổng lợi nhuận kế toán trước thuế thu nhập doanh nghiệp</td>
						   <td class="align-c">A1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctA1"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>B</b></td>
						   <td class="align-l"><b>Xác định thu nhập chịu thuế theo Luật thuế thu nhập doanh nghiệp </b></td>
						   <td class="align-c"><b>B</b></td>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Điều chỉnh tăng tổng lợi nhuận trước thuế thu nhập doanh nghiệp 
(B1= B2+B3+B4+B5+B6 +B7)</td>
						   <td class="align-c">B1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB1"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.1</td>
						   <td class="align-l">Các khoản điều chỉnh tăng doanh thu</td>
						   <td class="align-c">B2</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB2"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.2</td>
						   <td class="align-l">Chi phí của phần doanh thu điều chỉnh giảm  </td>
						   <td class="align-c">B3</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB3"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.3</td>
						   <td class="align-l">Các khoản chi không được trừ khi xác định thu nhập chịu thuế</td>
						   <td class="align-c">B4</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB4"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.4</td>
						   <td class="align-l">Thuế thu nhập đã nộp cho phần thu nhập nhận được ở nước ngoài</td>
						   <td class="align-c">B5</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB5"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.5</td>
						   <td class="align-l">Điều chỉnh tăng lợi nhuận do xác định giá thị trường đối với giao dịch liên kết</td>
						   <td class="align-c">B6</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB6"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.6</td>
						   <td class="align-l">Các khoản điều chỉnh làm tăng lợi nhuận trước thuế khác</td>
						   <td class="align-c">B7</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB7"/></td>
  					    </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Điều chỉnh giảm tổng lợi nhuận trước thuế thu nhập doanh nghiệp (B8=B9+B10+B11+B12) </td>
						   <td class="align-c">B8</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB8"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.1</td>
						   <td class="align-l">Giảm trừ các khoản doanh thu đã tính thuế năm trước</td>
						   <td class="align-c">B9</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB9"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.2</td>
						   <td class="align-l">Chi phí của phần doanh thu điều chỉnh tăng </td>
						   <td class="align-c">B10</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB10"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.3</td>
						   <td class="align-l">Các khoản điều chỉnh làm giảm lợi nhuận trước thuế khác</td>
						   <td class="align-c">B11</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB11"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Tổng thu nhập chịu thuế (B12=A1+B1-B8)</td>
						   <td class="align-c">B12</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB12"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3.1</td>
						   <td class="align-l">Thu nhập chịu thuế từ hoạt động sản xuất kinh doanh</td>
						   <td class="align-c">B13</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB13"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3.2</td>
						   <td class="align-l">Thu nhập chịu thuế từ hoạt động chuyển nhượng bất động sản (B14=B12-B13)</td>
						   <td class="align-c">B14</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctB14"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>C</b></td>
						   <td class="align-l"><b>Xác định thuế thu nhập doanh nghiệp (TNDN) phải nộp từ hoạt động sản xuất kinh doanh</b></td>
						   <td/>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thu nhập chịu thuế (C1 = B13)</td>
						   <td class="align-c">C1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC1"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thu nhập miễn thuế</td>
						   <td class="align-c">C2</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC2"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Chuyển lỗ và bù trừ lãi, lỗ</td>
						   <td class="align-c">C3</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC3"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3.1</td>
						   <td class="align-l">Lỗ từ hoạt động SXKD được chuyển trong kỳ </td>
						   <td class="align-c">C3a</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC3a"/></td>
						 </tr>  
						 	<tr>
						   <td class="align-c">3.2</td>
						   <td class="align-l">Lỗ từ chuyển nhượng BĐS được bù trừ với lãi của hoạt động SXKD</td>
						   <td class="align-c">C3b</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC3b"/></td>
						 </tr>  					 
						 <tr>
						   <td class="align-c">4</td>
						   <td class="align-l">Thu nhập tính thuế (TNTT) (C4=C1-C2-C3a-C3b)</td>
						   <td class="align-c">C4</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC4"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">5</td>
						   <td class="align-l">Trích lập quỹ khoa học công nghệ (nếu có)</td>
						   <td class="align-c">C5</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC5"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6</td>
						   <td class="align-l">TNTT sau khi đã trích lập quỹ khoa học công nghệ (C6=C4-C5=C7+C8+C9)</td>
						   <td class="align-c">C6</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC6"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6.1</td>
						   <td class="align-l">Trong đó: + Thu nhập tính thuế tính theo thuế suất 22% (bao gồm cả thu nhập được áp dụng thuế suất ưu đãi)</td>
						   <td class="align-c">C7</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC7"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6.2</td>
						   <td class="align-l">  + Thu nhập tính thuế tính theo thuế suất 20% (bao gồm cả thu nhập được áp dụng thuế suất ưu đãi)</td>
						   <td class="align-c">C8</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC8"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c" rowspan="2">6.3</td>
						   <td class="align-l"> + Thu nhập tính thuế tính theo thuế suất không ưu đãi khác</td>
						   <td class="align-c">C9</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC9"/></td>
						 </tr>  
						 <tr>
						   <td class="align-l">+ Thuế suất không ưu đãi khác</td>
						   <td class="align-c">C9a</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC9a"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">7</td>
						   <td class="align-l">Thuế TNDN từ hoạt động SXKD tính theo thuế suất không ưu đãi (C10 =(C7 x 22%) + (C8 x 20%) + (C9 x C9a))</td>
						   <td class="align-c">C10</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC10"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">8</td>
						   <td class="align-l">Thuế TNDN chênh lệch do áp dụng mức thuế suất ưu đãi</td>
						   <td class="align-c">C11</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC11"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">9</td>
						   <td class="align-l">Thuế TNDN được miễn, giảm trong kỳ</td>
						   <td class="align-c">C12</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC12"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">9.1</td>
						   <td class="align-l">Trong đó: + Số thuế TNDN được miễn, giảm theo Hiệp định</td>
						   <td class="align-c">C13</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC13"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">9.2</td>
						   <td class="align-l"> + Số thuế được miễn, giảm không theo Luật Thuế TNDN </td>
						   <td class="align-c">C14</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC14"/></td>
						 </tr>
						 <tr>
						   <td class="align-c">11</td>
						   <td class="align-l">Số thuế thu nhập đã nộp ở nước ngoài được trừ trong kỳ tính thuế</td>
						   <td class="align-c">C15</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC15"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">12</td>
						   <td class="align-l">Thuế TNDN của hoạt động sản xuất kinh doanh (C16=C10-C11-C12-C15)</td>
						   <td class="align-c">C16</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctC16"/></td>
						 </tr> 						  						 						 						 						 						 						  
						 <tr>
						   <td class="align-c"><b>D</b></td>
						   <td class="align-l"><b>Tổng số thuế TNDN phải nộp  (D=D1+D2+D3)</b></td>
						   <td class="align-c"><b>D</b></td>
						   <td class="number align-r"><b><xsl:value-of select="$tkchinh/ctD"/></b></td>
						 </tr> 
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thuế TNDN của hoạt động sản xuất kinh doanh (D1=C16)</td>
						   <td class="align-c">D1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctD1"/></td>
						 </tr> 
						  
						  <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thuế TNDN từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">D2</td>
						   <td class="number align-r"><b><xsl:value-of select="$tkchinh/ctD2"/></b></td>
						 </tr> 
						  
						  	<tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Thuế TNDN phải nộp khác (nếu có)</td>
						   <td class="align-c">D3</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctD3"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c"><b>E</b></td>
						   <td class="align-l"><b>Số thuế TNDN đã tạm nộp trong năm (E = E1+E2+E3)</b></td>
						   <td class="align-c"><b>E</b></td>
						   <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/ctE"/></b></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thuế TNDN của hoạt động sản xuất kinh doanh </td>
						   <td class="align-c">E1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctE1"/></td>
						 </tr>
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thuế TNDN từ hoạt động chuyển nhượng bất động sản </td>
						   <td class="align-c">E2</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctE2"/></td>
						 </tr>
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Thuế TNDN phải nộp khác (nếu có) </td>
						   <td class="align-c">E3</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctE3"/></td>
						 </tr>						 						 						 
						 <tr>
						   <td class="align-c"><b>G</b></td>
						   <td class="align-l"><b>Tổng số thuế TNDN còn phải nộp (G = G1+G2+G3)</b></td>
						   <td class="align-c"><b>G</b></td>
						   <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/ctG"/></b></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thuế TNDN của hoạt động sản xuất kinh doanh (G1 = D1-E1)</td>
						   <td class="align-c">G1</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctG1"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thuế TNDN từ hoạt động chuyển nhượng bất động sản (G2 = D2-E2)</td>
						   <td class="align-c">2</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctG2"/></td>
						 </tr>  	
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Thuế TNDN phải nộp khác (nếu có) (G3 = D3-E3)</td>
						   <td class="align-c">G3</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ctG3"/></td>
						 </tr>
						 <tr>
						   <td class="align-c"><b>H</b></td>
						   <td class="align-l"><b>20% số thuế TNDN phải nộp (H = D*20%)</b></td>
						   <td class="align-c"><b>H</b></td>
						   <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/ctH"/></b></td>
						 </tr>  	
						 <tr>
						   <td class="align-c"><b>I</b></td>
						   <td class="align-l"><b>Chênh lệch giữa số thuế TNDN còn phải nộp với 20% số thuế TNDN phải nộp (I = G-H)</b></td>
						   <td class="align-c"><b>I</b></td>
						   <td class="align-r"><b class="number"><xsl:value-of select="$tkchinh/ctI"/></b></td>
						 </tr>						   						 					 						 
					   </table>
			    <div/>
			    <div class="align-l"><b>L. Gia hạn nộp thuế (nếu có)</b></div>
 				<div class="align-l">[L1] Đối tượng được gia hạn <xsl:if test="$tkchinh/GiaHanNopThue/ctL1 = 'true'"> [x] </xsl:if>  <xsl:if test="$tkchinh/GiaHanNopThue/ctL1 = 'false'">[]</xsl:if>	<xsl:if test="$tkchinh/GiaHanNopThue/ctL1 = '1'"> [x]</xsl:if> <xsl:if test="$tkchinh/GiaHanNopThue/ctL1 = '0'">[]</xsl:if></div>	 
 				<div class="align-l">[L2] Trường hợp được gia hạn nộp thuế TNDN theo:   <xsl:value-of select="$tkchinh/GiaHanNopThue/ctL2_ten"/></div>	 
 				<div class="align-l">[L3] Thời hạn được gia hạn: <xsl:value-of select="$tkchinh/GiaHanNopThue/ctL3"/></div>	 
 				<div class="align-l">[L4] Số thuế TNDN được gia hạn:  <xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaHanNopThue/ctL4)"/></div>	 
 				<div class="align-l">[L5] Số thuế TNDN không được gia hạn:  <xsl:value-of select="ihtkk:formatNumber($tkchinh/GiaHanNopThue/ctL5)"/></div>	  
		        <div/>
			    <div class="align-l"><b>M.Tiền chậm nộp của khoản chênh lệch từ 20% trở lên đến ngày hết hạn nộp hồ sơ quyết toán thuế TNDN
(trường hợp kê khai quyết toán và nộp thuế theo quyết toán trước thời hạn thì tính đến ngày nộp thuế)</b></div>
 				<div class="align-l">[M1] Số ngày chậm nộp: <xsl:value-of select="$tkchinh/TienChamNop/CTM1/soNgay"/> ngày, từ ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TienChamNop/CTM1/tuNgay, 'dd/mm/yyyy')"/> đến ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/TienChamNop/CTM1/denNgay, 'dd/mm/yyyy')"/></div>	 
 				<div class="align-l">[M2]  Số tiền chậm nộp: <xsl:value-of select="$tkchinh/TienChamNop/ctM2"/>  </div>	 
 			     <div/>
<div class="align-l"><b>I. Ngoài các Phụ lục của  tờ khai này, chúng tôi gửi kèm theo các tài liệu sau:</b></div>
 		          <table class="tkhai_table">
 		           <tr>
 		             <td class="align-c"><b>STT</b></td>
 		             <td class="align-l"><b>Tên tài liệu</b></td>
 				   </tr>
 		           <xsl:for-each select="$tkchinh/TaiLieu_Guikem/Tailieuguikem">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenTaiLieu"/></td>
							</tr>
 				  </xsl:for-each>
				</table>					   
		 </div>		
      </div>	
   <table style="page-break-inside: avoid;width:100%">
<tr>
<td>		   	
		<xsl:call-template name="tkhaiFooter"/>
		<div><i><u><b>Ghi chú:</b></u> - TNDN: Thu nhập doanh nghiệp </i></div><br/>
	 <div id="sigDiv"/>
</td>
</tr>
</table>		
	      	</xsl:template>		
</xsl:stylesheet>