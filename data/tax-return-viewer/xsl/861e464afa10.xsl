<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader-plucBCTC132_BCDTK">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="tenPL1"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				
				
				<table class="ttinnnt_table">
				<tr>
					<td class="align-c" rowSpan="2">
					<p>Đơn vị báo cáo: <xsl:value-of select="translate($ttkthue/NNT/tenNNT,$smallcase,$uppercase)"/></p>
					<p>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>,<xsl:value-of select="$ttkthue/NNT/phuongXa"/>, <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/></p>
					
					</td>
					<tr>
			<td style="width:50%;text-align:center">
				<b>Mẫu số F01 – DNSN</b>

<br/><i>(Ban hành kèm theo Thông tư số 132/2018/TT-BTC Ngày 28/12/2018 của Bộ Tài chính)</i>
				
            </td>
		
		</tr>
					
				</tr>
				
				<tr>
				<td class="align-c" colspan="2">
					<br/>
		<b>
						BẢNG CÂN ĐỐI TÀI KHOẢN
						 </b>
					</td>
				</tr>
				<tr>
					<td class="align-c" colspan="2">
					
					Năm <xsl:value-of select="ihtkk:stringDatetime($denNgay,'yyyy')"/>
					</td>
				</tr>
				
				
			</table>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-BCTC71">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<div class="footer_div">
		<table width="100%">
            <td class="align-c" width="33%">								
                                    <b>NGƯỜI LẬP BIỂU</b><br/>(Ký, họ tên) 
							
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/nguoiLapBieu"/>
									<br/>
			</td>       
			<td class="align-c" width="33%">								
                                    <b>KẾ TOÁN TRƯỞNG</b><br/>(Ký, họ tên) 
									
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/keToanTruong"/>
									<br/>
			</td>       
            <td class="align-c" width="33%">								
                                    <i>Lập, ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/CDKT_HoatDongLienTuc/ngayLap,'yyyy')"/></i><br/>
									<b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT </b><br/><i>(Ký, họ tên, đóng dấu) </i>
								
									<br/><br/><br/><xsl:value-of select="$tkchinh/CDKT_HoatDongLienTuc/giamDoc"/>
									<br/>
			</td>
	    </table>		
				
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
			<xsl:variable name="moTaBieuMau" select="'Kèm theo Thông tư số 71/2024/TT-BTC ngày 07 tháng 10 năm 2024 của Bộ trưởng Bộ Tài chín'"/>
		<xsl:variable name="ghiChuPL2" select="''"/>
			<xsl:call-template name="tkhaiHeader-plucBCTC132_BCDTK">
		<xsl:with-param name="mauTKhai" select="'F01 - HTX'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG CÂN ĐỐI TÀI KHOẢN'"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL2"/>
	 </xsl:call-template>

<!-- LƯU CHUYỂN TIỀN TỆ TRỰC TIẾP  -->

	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCDTK">	
	<xsl:variable name="pluc04" select="HSoThueDTu/HSoKhaiThue/PLuc/PL_BCDTK"/>	
	

	 
	<div class="ndungtkhai_div">
	<div class="content">
	
<div class="align-r"><i>Đơn vị tính: Đồng Việt Nam</i></div><br/>
    <table class="tkhai_table">
        <tr>
            <td class="align-c" rowspan="2"><b>Số hiệu tài khoản </b></td>
            <!-- <td class="align-c" rowspan="3"><b>Thuyết minh </b></td> -->
			<td class="align-c" rowspan="2"><b>Tên tài khoản </b></td>
            <td class="align-c" colspan="2"><b>Số dư đầu kỳ</b></td>
           <td class="align-c" colspan="2"><b>Số phát sinh trong kỳ</b></td>
           <td class="align-c" colspan="2"><b>Số dư cuối kỳ</b></td>
        </tr>
		
        <tr>
			

			<td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
			<td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
            <td class="align-c"><b>Nợ</b></td>
			<td class="align-c"><b>Có</b></td>
		  </tr>      
        
        <tr>
            <td class="align-c"><b>A</b></td>
			 <td class="align-c"><b>B</b></td>
            <td class="align-c"><b>1</b></td>
            <td class="align-c"><b>2</b></td>
            <td class="align-c"><b>3</b></td>
            <td class="align-c"><b>4</b></td>
			<td class="align-c"><b>5</b></td>
            <td class="align-c"><b>6</b></td>
        </tr>
		 <tr>
		   <td/>
           <td><b>LOẠI TÀI KHOẢN TÀI SẢN</b></td>
		   <td/>
		   <td/>
		   <td/>
		    <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		   <td>111</td>
		    <td>1.Tiền </td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct111"/></td>
        </tr>     
		<tr>
		     <td>1111</td>
            <td>Tiền mặt</td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1111"/></td>
        </tr>   
        <tr>
            <td>1112</td>		
            <td>Tiền gửi ngân hàng</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1112"/></td>
        </tr>        
        <tr>  
		    <td>131</td>	
            <td>Các khoản nợ phải thu</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct131"/></td>
        </tr>       
        
         <tr>  
            <td>1311</td>	
            <td>Phải thu của khách hàng</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1311"/></td>
        </tr>  
		<tr> 
             <td>1313</td>	
             <td>Thuế GTGT được khấu trừ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1313"/></td>
        </tr>          
		<tr> 
            <td>1318</td>	
            <td>Các khoản nợ phải thu khác</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1318"/></td>
        </tr>  
		<tr> 
            <td>152</td>	
            <td>Hàng tồn kho</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct152"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct152"/></td>
        </tr>  
		<tr> 
            <td>1521</td>	
            <td>Nguyên vật liệu, dụng cụ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1521"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1521"/></td>
        </tr>
		<tr> 
            <td>1524</td>	
            <td>Chi phí sản xuất kinh doanh dở dang</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1524"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1524"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1524"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1524"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1524"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1524"/></td>
        </tr>
		<tr> 
            <td>1526</td>	
            <td>Thành phẩm, hàng hoá</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct1526"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct1526"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct1526"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct1526"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct1526"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct1526"/></td>
        </tr>
		<tr> 
            <td>211</td>	
            <td>Tài sản cố định</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct211"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct211"/></td>
        </tr>
         <tr>
		 <td/>
           <td><b>LOẠI TÀI KHOẢN NỢ PHẢI TRẢ</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td>331</td>
            <td>Các khoản nợ phải trả</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct331"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct331"/></td>
        </tr>
		 <tr>
		    <td>3311</td>
            <td>Phải trả người lao động</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3311"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3311"/></td>
        </tr>
		<tr>
		    <td>3312</td>
            <td>Các khoản trích theo lương</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3312"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3312"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3312"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3312"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3312"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3312"/></td>
        </tr>
		<tr>
		    <td>3313</td>
            <td>Thuế và các khoản phải nộp nhà nước</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3313"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3313"/></td>
        </tr>
		<tr>
		    <td>33131</td>
            <td>Thuế giá trị gia tăng phải nộp</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct33131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct33131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct33131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct33131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct33131"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct33131"/></td>
        </tr>
		<tr>
		    <td>33134</td>
            <td>Thuế thu nhập doanh nghiệp</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct33134"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct33134"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct33134"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct33134"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct33134"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct33134"/></td>
        </tr>
		<tr>
		    <td>33138</td>
            <td>Thuế khác, phí, lệ phí và các khoản phải nộp Nhà nước</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct33138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct33138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct33138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct33138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct33138"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct33138"/></td>
        </tr>
		<tr>
		    <td>3318</td>
            <td>Các khoản nợ phải trả khác</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct3318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct3318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct3318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct3318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct3318"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct3318"/></td>
        </tr>
		<tr>
		<td/>
           <td><b>LOẠI TÀI KHOẢN VỐN CHỦ SỞ HỮU</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
          <tr>
		    <td>411</td>
            <td>Vốn chủ sở hữu</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct411"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct411"/></td>
        </tr>
		<tr>
		    <td>4111</td>
            <td>Vốn góp của chủ sở hữu</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4111"/></td>
        </tr>
		<tr>
		    <td>4118</td>
            <td>Lợi nhuận sau thuế chưa phân phối</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct4118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct4118"/></td>
        </tr>
		<tr>
		<td/>
           <td><b>LOẠI TÀI KHOẢN XÁC ĐỊNH KẾT QUẢ KINH DOANH</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
		<tr>
		<td/>
           <td><b>Doanh thu và thu nhập</b></td>
		   <td/>
		   <td/>
		   <td/>
		 <td/>
		   <td/>
		   <td/>
        </tr>
		<tr>
		    <td>9111</td>
            <td>(9111=91111+91118)</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct9111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct9111"/></td>
        </tr>
		<tr>
		    <td>91111</td>
            <td>Doanh thu bán hàng và cung cấp dịch vụ</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct91111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct91111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct91111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct91111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct91111"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct91111"/></td>
        </tr>
		<tr>
		    <td>91118</td>
            <td>Thu nhập khác</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct91118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct91118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct91118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct91118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct91118"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct91118"/></td>
        </tr>
		<tr>
		    <td>9112</td>
            <td>Các khoản chi phí(9112=91121+91122)</td>
            <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct9112"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct9112"/></td>
        </tr>
		<tr>
		    <td>91121</td>
            <td>Giá vốn hàng bán</td>
           <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct91121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct91121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct91121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct91121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct91121"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct91121"/></td>
        </tr>
		<tr>
		    <td>91122</td>
            <td>chi phí khác</td>
             <td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_No/ct91122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuDauKy_Co/ct91122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_No/ct91122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoPhatSinh_Co/ct91122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_No/ct91122"/></td>
			<td class="number align-r"><xsl:value-of select="$pluc04/SoDuCuoiKy_Co/ct91122"/></td>
        </tr>
 </table>
 </div>	
 </div>
    <br/><br/>
    
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  	
<xsl:call-template name="tkhaiFooter-BCTC71">   
</xsl:call-template>


<div id="sigDiv"/>
</td>
</tr>


</table>
</xsl:if>
	</xsl:template>
</xsl:stylesheet>