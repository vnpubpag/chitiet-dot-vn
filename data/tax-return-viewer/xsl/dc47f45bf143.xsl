<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="BieuNguDatNuoc">
        <xsl:param name="mauTKhai_"/>
        <xsl:param name="moTaBieuMau_"/>
        <xsl:param name="ttkthue_"/>
        <xsl:param name="ghuchuTK_"/>
        <xsl:param name="mauTBao"/>
        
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
    </xsl:template><xsl:template name="tkhaiHeader-03TNDN">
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
                        [<xsl:if test="$tkchinh/doanhNghiepCoCSoHToanPThuoc = 'true' ">x</xsl:if>]  Doanh nghiệp có cơ sở sản xuất hạch toán phụ thuộc
                    </td>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 28/2011/TT-BTC  ngày 28/02/2011 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
	 <xsl:call-template name="tkhaiHeader-03TNDN">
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
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctA1)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>B</b></td>
						   <td class="align-l"><b>Xác định thu nhập chịu thuế theo Luật thuế thu nhập doanh nghiệp </b></td>
						   <td class="align-c"><b>B</b></td>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Điều chỉnh tăng tổng lợi nhuận trước thuế thu nhập doanh nghiệp (B1= B2+B3+B4+B5+B6)</td>
						   <td class="align-c">B1</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB1)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.1</td>
						   <td class="align-l">Các khoản điều chỉnh tăng doanh thu</td>
						   <td class="align-c">B2</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB2)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.2</td>
						   <td class="align-l">Chi phí của phần doanh thu điều chỉnh giảm  </td>
						   <td class="align-c">B3</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB3)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.3</td>
						   <td class="align-l">Các khoản chi không được trừ khi xác định thu nhập chịu thuế</td>
						   <td class="align-c">B4</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB4)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.4</td>
						   <td class="align-l">Thuế thu nhập đã nộp cho phần thu nhập nhận được ở nước ngoài</td>
						   <td class="align-c">B5</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB5)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1.5</td>
						   <td class="align-l">Các khoản điều chỉnh làm tăng lợi nhuận trước thuế khác</td>
						   <td class="align-c">B6</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB6)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Điều chỉnh giảm tổng lợi nhuận trước thuế thu nhập doanh nghiệp (B7=B8+B9+B10+B11)  </td>
						   <td class="align-c">B7</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB7)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.1</td>
						   <td class="align-l">Lợi nhuận từ hoạt động không thuộc diện chịu thuế thu nhập doanh nghiệp</td>
						   <td class="align-c">B8</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB8)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.2</td>
						   <td class="align-l">Giảm trừ các khoản doanh thu đã tính thuế năm trước </td>
						   <td class="align-c">B9</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB9)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2.3</td>
						   <td class="align-l">Chi phí của phần doanh thu điều chỉnh tăng </td>
						   <td class="align-c">B10</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB10)"/></td>
						 </tr>  
						  <tr>
						   <td class="align-c">2.4</td>
						   <td class="align-l">Các khoản điều chỉnh làm giảm lợi nhuận trước thuế khác</td>
						   <td class="align-c">B11</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB11)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Tổng thu nhập chịu thuế (B12=A1+B1-B7)</td>
						   <td class="align-c">B12</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB12)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3.1</td>
						   <td class="align-l">Thu nhập chịu thuế từ hoạt động sản xuất kinh doanh
(B13=B12-B14)</td>
						   <td class="align-c">B13</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB13)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3.2</td>
						   <td class="align-l">Thu nhập chịu thuế từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">B14</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctB14)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>C</b></td>
						   <td class="align-l"><b>Xác định thuế TNDN phải nộp từ hoạt động sản xuất kinh doanh</b></td>
						   <td/>
						   <td/>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thu nhập chịu thuế (C1 = B13)</td>
						   <td class="align-c">C1</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC1)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thu nhập miễn thuế</td>
						   <td class="align-c">C2</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC2)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Lỗ từ các năm trước được chuyển sang </td>
						   <td class="align-c">C3</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC3)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">4</td>
						   <td class="align-l">Thu nhập tính thuế (C4=C1-C2-C3)</td>
						   <td class="align-c">C4</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC4)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">5</td>
						   <td class="align-l">Trích lập quỹ khoa học công nghệ (nếu có)</td>
						   <td class="align-c">C5</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC5)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6</td>
						   <td class="align-l">Thu nhập tính thuế sau khi đã trích lập quỹ khoa học công nghệ
(C6=C4-C5)</td>
						   <td class="align-c">C6</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC6)"/></td>
						 </tr>  
							 <tr>
						   <td class="align-c">7</td>
						   <td class="align-l">Thuế TNDN từ hoạt động SXKD tính theo thuế suất phổ thông 
(C7=C6 x 25%)</td>
						   <td class="align-c">C7</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC7)"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">8</td>
						   <td class="align-l">Thuế TNDN chênh lệch do áp dụng mức thuế suất khác mức thuế suất 25% </td>
						   <td class="align-c">C8</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC8)"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">9</td>
						   <td class="align-l">Thuế TNDN được miễn, giảm trong kỳ</td>
						   <td class="align-c">C9</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC9)"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">10</td>
						   <td class="align-l">Số thuế thu nhập đã nộp ở nước ngoài được trừ trong kỳ tính thuế</td>
						   <td class="align-c">C10</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC10)"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c">11</td>
						   <td class="align-l">Thuế thu nhập doanh nghiệp của hoạt động sản xuất kinh doanh
(C11=C7-C8-C9-C10)</td>
						   <td class="align-c">C11</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctC11)"/></td>
						 </tr> 
						 <tr>
						   <td class="align-c"><b>D</b></td>
						   <td class="align-l"><b>Thuế TNDN từ hoạt động chuyển nhượng bất động sản còn phải nộp sau khi trừ thuế TNDN đã nộp ở địa phương khác</b></td>
						   <td/>
						   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctD)"/></b></td>
						 </tr>  
						 <tr>
						   <td class="align-c"><b>E</b></td>
						   <td class="align-l"><b>Tổng số thuế TNDN phải nộp trong kỳ</b></td>
						   <td class="align-c"><b>E</b></td>
						   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctE)"/></b></td>
						 </tr>  
						 <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Thuế thu nhập doanh nghiệp của hoạt động sản xuất kinh doanh</td>
						   <td class="align-c">E1</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctE1)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Thuế TNDN từ hoạt động chuyển nhượng bất động sản</td>
						   <td class="align-c">E2</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ctE2)"/></td>
						 </tr>  
				   </table>
			    <div/>
		
 		        <div class="align-l"><b>D. Ngoài các Phụ lục của  tờ khai này, chúng tôi gửi kèm theo các tài liệu sau:</b></div>
 		          <table>
 		           <tr>
 		             <td class="align-c"><b>STT</b></td>
 		             <td class="align-l"><b>Tên tài liệu</b></td>
 				   </tr>
 		           <xsl:for-each select="$tkchinh/TaiLieu_Guikem/Tailieuguikem">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="tenDocument"/></td>
							</tr>
 				  </xsl:for-each>
				</table>					   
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
		   Hạch toán chỉ tiêu [E] vào mục 1050 tiểu mục <xsl:value-of select="$tkchinh/tieuMucHachToan"/>
		</div>
<div id="sigDiv"/>
</td>
</tr>
</table>		
	      	</xsl:template>		
</xsl:stylesheet>